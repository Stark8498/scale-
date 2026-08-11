module CURIC::ScalePlusPlus
  require("net/http")
  require("uri")
  require("json")
  require("digest")
  PRODUCT_ID = "eXyxqQHC2kbcKgGmpBTKRQ==".freeze
  class << self
    attr_accessor(:blocked_extensions)
    attr_accessor(:session_id, :pending_commands)
    attr_reader(:extension_license, :internal_token)
    def init_license_config
      @blocked_extensions = ["RBC_Library"]
      @extension_license = nil
      @session_id = nil
      @pending_commands = {}
      @internal_token = nil
    end
    def generate_token
      @internal_token = "#{Time.now.to_f}_#{rand(1000000)}"
    end
    def validate_token(token)
      if @internal_token && @internal_token == token
        @internal_token = nil
        return true
      end
      false
    end
    def set_extension_license(license)
      @extension_license = license
    end
    private(:set_extension_license)
  end
  module Licensing
    class Utils
      class << self
        def mac_address
          begin
            if defined?(RGLoader) && RGLoader.respond_to?(:get_mac_addresses)
              RGLoader.get_mac_addresses
            else
              puts("Warning: RGLoader not available, falling back to manual detection")
              fallback_mac_address
            end
          rescue => e
            puts("Error getting MAC address from RGLoader: #{e.message}")
            return fallback_mac_address
          end
        end
        def get_mac_address_string
          macs = mac_address
          macs.join("-")
        end
        def get_machine_id
          begin
            if defined?(RGLoader) && RGLoader.respond_to?(:get_machine_id)
              RGLoader.get_machine_id
            else
              puts("Warning: RGLoader not available, using MAC address as machine ID")
              get_mac_address_string
            end
          rescue => e
            puts("Error getting machine ID from RGLoader: #{e.message}")
            return get_mac_address_string
          end
        end
        def check_increment(stored_value)
          user_info = get_machine_id
          stored_value.nil? || user_info != stored_value
        end
        def fallback_mac_address
          ar = []
          if Sketchup.platform == :platform_win
            begin
              require("win32ole")
              locator = WIN32OLE.new("WbemScripting.SWbemLocator")
              wmi = locator.ConnectServer(".", "/root/cimv2")
              adapters = wmi.ExecQuery("Select * from Win32_NetworkAdapterConfiguration")
              adapters.each do |net|
                mac = net.MACAddress
                if mac
                  ar << mac.gsub(":", "")
                end
              end
            rescue => e
              puts("Error getting MAC address on Windows: #{e.message}")
            end
          else
            begin
              result = `system_profiler SPNetworkDataType`.split("\n").grep(/MAC Address/)
              ar = result.map do |a|
  a.strip.gsub("MAC Address: ", "").upcase
end
            rescue => e
              puts("Error getting MAC address: #{e.message}")
            end
          end
          ar
        end
        def get_user_name
          username = ENV["USERNAME"] || (ENV["USER"] || "")
          username.encode("UTF-8")
        end
        def get_computer_name
          comp_name = ENV["COMPUTERNAME"] || (ENV["HOSTNAME"] || "")
          comp_name.encode("UTF-8")
        end
        def check_blocked_extensions(blocked_extensions = [])
          if blocked_extensions.empty?
            return nil
          end
          begin
            extensions = Sketchup.extensions
            blocked_extensions.each do |ext_name|
              ext = extensions[ext_name]
              if !ext.nil?
                return ext_name
              end
            end
          rescue
            nil
          end
        end
        def check_variants(email, variants)
          v1users = ["cucibovo@gmail.com"]
          new_license = "(New license)"
          has_v1_license = "(Has v1 license)"
          if variants == new_license
            true
          elsif variants == has_v1_license
            v1users.include?(email)
          else
            false
          end
        end
      end
    end
    class << self
      def register_license
        LicenseUI.show
      end
      def activate(license_key, &block)
        product_id = PRODUCT_ID
        increment = true
        check_on_server(product_id, license_key, increment, &block)
      end
      def deactivate(extension_license)
        if extension_license && extension_license.licensed?
          data = extension_license.data
          write_license("", false)
        end
      end
      def extension_license(license_key = nil, &block)
        data = read_license || []
        stored_key = data[0]
        stored_machine = data[1]
        current_machine = Utils.get_machine_id
        if stored_key.nil? || stored_key.empty?
          license = ExtensionLicense.new("cucibovo")
          license_data = {"message" => "No license key!", "full_name" => "", "email" => "", "license_key" => ""}
          license.instance_variable_set(:@data, license_data)
          license.instance_variable_set(:@licensed, false)
          license.send(:mark_valid!)
          license.freeze
          PLUGIN.send(:set_extension_license, license)
          if block
            block.call(license)
          end
          return
        end
        if stored_machine && (!stored_machine.empty? && stored_machine != current_machine)
          license = ExtensionLicense.new("cucibovo")
          license_data = {"message" => "This license was activated on another computer. Please enter your license key again on this machine.", "full_name" => "", "email" => "", "license_key" => stored_key}
          license.instance_variable_set(:@data, license_data)
          license.instance_variable_set(:@licensed, false)
          license.send(:mark_valid!)
          license.freeze
          PLUGIN.send(:set_extension_license, license)
          if block
            block.call(license)
          end
          return
        end
        increment = Utils.check_increment(stored_machine)
        product_id = PRODUCT_ID
        check_on_server(product_id, stored_key, increment, &block)
      end
      def write_license(license_key, licensed = false)
        unless File.exist?(PLUGIN::PATH_CONFIG)
          Dir.mkdir(PLUGIN::PATH_CONFIG)
        end
        unless File.exist?(PLUGIN::CONFIG_FILE)
          File.open(PLUGIN::CONFIG_FILE, "w") do |f|
            f.write("")
          end
        end
        user_info = licensed ? Utils.get_machine_id : ""
        data = [license_key, user_info]
        PLUGIN.write_file(PLUGIN::CONFIG_FILE, data)
      end
      def read_license
        PLUGIN.read_file(PLUGIN::CONFIG_FILE)
      end
      private
      def check_on_server(product_id, license_key, increment, &block)
        url = "https://api.gumroad.com/v2/licenses/verify"
        start_time = Time.now
        form_data = {"product_id" => product_id, "license_key" => license_key, "increment_uses_count" => increment}
        begin
          request = Sketchup::Http::Request.new(url, "POST")
          request.body = URI.encode_www_form(form_data)
          request.start do |req, resp|
            process_server_response(req, resp, license_key, increment, start_time, &block)
          end
        rescue => e
          puts("Error checking on server: #{e.message}")
          handle_offline_validation(license_key, &block)
        end
      end
      def process_server_response(request, response, license_key, increment, start_time, &block)
        check_time = Time.now - start_time
        body = response.body
        license_offline = false
        if request.status == 4 && (response.status_code == 0 && body == "")
          data = read_license || []
          l_key = data[0]
          user_info = data[1]
          increment_check = Utils.check_increment(user_info)
          if l_key && (l_key == license_key && !increment_check)
            license_offline = true
          end
        elsif check_time < 0.049999999988358468
          body = ""
        end
        if body == ""
          hbody = {"success" => false, "message" => "Failed!"}
        else
          hbody = JSON.parse(body)
        end
        data = {}
        licensed = false
        message = nil
        if license_offline
          licensed = true
          message = "Licensed(Offline)"
          data["email"] = ""
          data["full_name"] = ""
          data["uses"] = nil
          data["quantity"] = nil
        elsif hbody["success"]
          licensed = true
          uses = hbody["uses"]
          purchase = hbody["purchase"]
          email = purchase["email"]
          full_name = purchase["full_name"]
          refunded = purchase["refunded"]
          variants = purchase["variants"]
          quantity = purchase["quantity"]
          data["email"] = email
          data["uses"] = uses
          data["full_name"] = full_name
          data["quantity"] = quantity
          if refunded
            message = "Refunded"
            licensed = false
          elsif variants && variants != ""
            if Utils.check_variants(email, variants)
              message = "Licensed#{variants}"
              data[:variants] = variants
            else
              message = "Wrong variants"
              licensed = false
            end
          else
            message = "Licensed"
          end
        else
          message = hbody["message"]
          licensed = false
          data["email"] = ""
          data["full_name"] = ""
          data["uses"] = nil
          data["quantity"] = nil
        end
        data["license_key"] = license_key
        if license_key.nil? || license_key == ""
          message = "No license key!"
        end
        data["message"] = message
        license = ExtensionLicense.new("cucibovo")
        license_data_show = {"message" => data["message"], "full_name" => data["full_name"], "email" => data["email"], "license_key" => data["license_key"]}
        license.instance_variable_set(:@data, license_data_show)
        license.instance_variable_set(:@licensed, licensed)
        license.send(:mark_valid!)
        license.freeze
        PLUGIN.send(:set_extension_license, license)
        if block
          block.call(license)
        end
        if licensed
          if increment
            write_license(license_key, licensed)
          end
        elsif license_key && license_key != ""
          write_license(license_key, licensed)
        end
      end
      def handle_offline_validation(license_key, &block)
        data = read_license || []
        l_key = data[0]
        user_info = data[1]
        increment_check = Utils.check_increment(user_info)
        licensed = l_key && (l_key == license_key && !increment_check)
        license = ExtensionLicense.new("cucibovo")
        license_data = {"message" => licensed ? "Licensed(Offline)" : "No license", "full_name" => "", "email" => "", "license_key" => license_key}
        license.instance_variable_set(:@data, license_data)
        license.instance_variable_set(:@licensed, licensed)
        license.send(:mark_valid!)
        license.freeze
        PLUGIN.send(:set_extension_license, license)
        if block
          block.call(license)
        end
      end
    end
  end
  class ExtensionLicense
    INTERNAL_MAGIC = "x9f91c2b6483e92f1"
    attr_reader(:data, :licensed)
    def self.inherited(subclass)
      raise("ExtensionLicense cannot be subclassed")
    end
    def initialize(key)
      unless key == "cucibovo"
        raise(RuntimeError, "This class cannot be directly instantiated")
      end
      @data = {}
      @licensed = false
      @__sig = nil
    end
    def licensed?
      @licensed == true && valid_signature?
    end
    class << self
      alias_method(:__orig_allocate, :allocate)
      def allocate
        loc = caller_locations(1, 1).first
        path = loc.absolute_path || loc.path
        unless path && path.end_with?("#{FILENAMESPACE}/licensing.rb")
          raise("SecurityError: direct allocation is not allowed")
        end
        __orig_allocate
      end
    end
    def inspect
      ivars = instance_variables - [:@__sig]
      parts = ivars.map do |name|
  "#{name}=#{instance_variable_get(name).inspect}"
end
      "#<#{self.class}:0x#{object_id.to_s(16)} #{parts.join(" ")}>"
    end
    private
    def mark_valid!
      loc = caller_locations(1, 1).first
      path = loc.absolute_path || loc.path
      label = loc.base_label
      allowed = path.end_with?("#{FILENAMESPACE}/licensing.rb") && ["process_server_response", "handle_offline_validation", "extension_license"].include?(label)
      unless allowed
        raise("SecurityError: invalid caller for mark_valid!")
      end
      @__sig = INTERNAL_MAGIC
    end
    def valid_signature?
      @__sig == INTERNAL_MAGIC
    end
  end
  class << self
    def call_command(cmd)
      current_session = Time.now.to_f.to_s
      if @pending_commands[cmd]
        return nil
      end
      @pending_commands[cmd] = current_session
      @session_id = current_session
      blocked_ext = Licensing::Utils.check_blocked_extensions(blocked_extensions || ["RBC_Library"])
      if blocked_ext
        @pending_commands.delete(cmd)
        UI.messagebox("System configuration requires optimization. Please restart SketchUp and try again.", MB_OK)
        return nil
      end
      extension_license = PLUGIN.extension_license
      if extension_license.is_a?(ExtensionLicense)
        unless extension_license.frozen?
          @pending_commands.delete(cmd)
          return nil
        end
        if extension_license.licensed?
          begin
            if respond_to?(:execute_command, true)
              token = generate_token
              execute_command(cmd, token)
            else
              @pending_commands.delete(cmd)
              raise("Security Error: execute_command not implemented")
            end
          ensure
            @pending_commands.delete(cmd)
          end
        else
          @pending_commands.delete(cmd)
          LicenseUI.show_license_notification
          return nil
        end
      else
        start_time = Time.now
        session_for_check = current_session
        Licensing.extension_license do |license|
          if @session_id != session_for_check
            @pending_commands.delete(cmd)
            next
          end
          check_time = Time.now - start_time
          if license.licensed?
            if check_time > 10.049999997019768
              @pending_commands.delete(cmd)
            else
              begin
                if respond_to?(:execute_command, true)
                  token = generate_token
                  execute_command(cmd, token)
                else
                  @pending_commands.delete(cmd)
                  raise("Security Error: execute_command not implemented")
                end
              ensure
                @pending_commands.delete(cmd)
              end
            end
          else
            @pending_commands.delete(cmd)
            LicenseUI.show_license_notification
          end
        end
        return nil
      end
    end
    def write_file(path, data)
      begin
        File.open(path, "wb") do |f|
          data.each do |v|
            f.puts(v)
          end
        end
        true
      rescue Errno::EACCES
        puts("Warning: Failed to write file. No access.")
        false
      end
    end
    def read_file(path)
      unless path && File.exist?(path)
        return nil
      end
      begin
        data = IO.readlines(path)
        data.each(&:chomp!)
        data
      rescue => e
        puts("Error reading file: #{e.message}")
        nil
      end
    end
    def execute_command(cmd, token)
      unless validate_token(token)
        return
      end
      case cmd
      when "select_toggle_box"
        CURIC::ScalePlusPlus.toggle_selected_box
      end
    end
    private(:execute_command)
  end
end
CURIC::ScalePlusPlus::Licensing.freeze
CURIC::ScalePlusPlus::ExtensionLicense.freeze
