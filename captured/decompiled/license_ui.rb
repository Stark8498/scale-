module CURIC::ScalePlusPlus
  module LicenseUI
    require("uri")
    require("json")
    def self.show(extension_license = nil)
      if @dialog && @dialog.visible?
        @dialog.close
      end
      unless extension_license
        return Licensing.extension_license do |el|
  show(el)
end
      end
      @dialog = UI::HtmlDialog.new({:dialog_title => "#{PLUGIN_NAME} License", :preferences_key => "Curic.License#{PLUGIN_ID}", :scrollable => true, :resizable => true, :width => 400, :height => 500, :min_width => 400, :min_height => 500})
      if PLUGIN.const_defined?(:TOOLS)
        has_tools = true
        logo = File.join(File.dirname(__FILE__), "Resources", "curic_plugins_logo.png")
        tools = TOOLS.map do |ex|
  "<span>#{ex::PLUGIN_ID}</span>"
end.join("<br>")
      else
        has_tools = false
      end
      html = "      <!DOCTYPE html>\n      <html>\n        <head>\n          <meta http-equiv=\"X-UA-Compatible\" content=\"IE=edge\" />\n          <meta http-equiv=\"Content-Type\" content=\"text/html; charset=UTF-8\">\n          <link href=\"https://fonts.googleapis.com/css?family=Open+Sans\" rel=\"stylesheet\">\n          <style>\n            body {\n              font-family: 'Open Sans', sans-serif;\n            }\n            input, textarea {\n              display:block;\n              padding:5px;\n              margin:5px;\n              width: calc(100% - 25px);\n              font-size:12px;\n            }\n            input[type=button] {\n              display:block;\n              padding:5px;\n              margin: auto;\n              font-size:14px;\n              width: 100%;\n            }\n            #header {\n              padding: 5px 10px;\n              margin:5px;\n              background-color: #009688;\n              color: white;\n              border-radius: 2px;\n            }\n            a {\n              font-size: 10pt;\n              padding: 5px;\n            }\n            table {\n              width: 100%;\n            }\n            img {\n              width: 128px;\n              height: 128px;\n              float: right;\n            }\n            .item {\n              padding: 5px;\n              margin-bottom: 5px;\n            }\n\n            a.button {\n              display: block;\n              padding: 5px 10px;\n              background-color: #009688;\n              color: white;\n              border-radius: 2px;\n              text-decoration: none;\n              text-align: center;\n            }\n\n            .buttons {\n              display: flex;\n              flex-direction: column;\n              gap: 10px;\n            }\n          </style>\n        </head>\n\n        <body>\n          <div id=\"header\" class=\"item\">\n            <table style=\"display: #{has_tools ? "table" : "none"}\">\n              <tr>\n                <td>#{tools}</td>\n                <td><img src=\"#{logo}\"></td>\n              </tr>\n            </table>\n            <h2 id=\"message\"></h2>\n          </div>\n\n          <div class=\"item\">\n            <label for=\"full_name\" ><b>User info</b></label>\n            <input id=\"full_name\" type=\"text\" disabled=\"disabled\" readonly>\n          </div>\n\n          <div class=\"item\">\n            <label for=\"email\"><b>Email</b></label>\n            <input id=\"email\" type=\"text\">\n          </div>\n\n          <div class=\"item\">\n            <label for=\"license_key\"><b>License Key</b></label>\n            <input id=\"license_key\" type=\"text\" placeholder=\"XXXXXXXX-XXXXXXXX-XXXXXXXX-XXXXXXXX\">\n          </div>\n\n          <div class=\"item buttons\">\n          <input type=\"button\" id=\"button_action\" onclick=\"buttonAction()\">\n          <a id=\"buy\" class=\"button\" href=\"\" onclick=\"openLink('https://www.curic.io/buy/#{product_url_id}')\">Buy a License</a>\n          </div>\n\n          <div class=\"item\">\n            <a href=\"\" onclick=\"openLink('https://www.curic.io')\">More products</a>\n            <a href=\"\" onclick=\"openLink('mailto:support@curic.io')\">support@curic.io</a>\n          </div>\n\n          <script>\n            document.addEventListener('contextmenu', event => event.preventDefault());\n\n            window.onload = function() { sketchup.ready(navigator.onLine) };\n\n            function buttonAction(){\n              // check online\n              var online = navigator.onLine\n              var action = document.getElementById(\"button_action\").value;\n              var license_key = document.getElementById(\"license_key\").value;\n              var email = document.getElementById(\"email\").value;\n              sketchup.action(action, license_key, email, online);\n            }\n            function openLink(link){\n              sketchup.openLink(link);\n            }\n            function setValues(values){\n              document.getElementById(\"message\").innerHTML = values.message;\n              document.getElementById(\"full_name\").value = values.full_name;\n              document.getElementById(\"email\").value = values.email;\n              document.getElementById(\"license_key\").value = values.license_key;\n\n              if (values.license){\n                document.getElementById(\"button_action\").value = \"Deactivate\";\n                document.getElementById(\"header\").style.backgroundColor = \"#009688\";\n                // set readonly for email and license_key\n                document.getElementById(\"email\").readOnly = true;\n                document.getElementById(\"license_key\").readOnly = true;\n                // hide buy link\n                document.getElementById(\"buy\").style.display = \"none\";\n              }\n              else {\n                document.getElementById(\"button_action\").value = \"Active\";\n                document.getElementById(\"header\").style.backgroundColor = \"#ff3f14\";\n                // remove readonly for email and license_key\n                document.getElementById(\"email\").readOnly = false;\n                document.getElementById(\"license_key\").readOnly = false;\n                // show buy link\n                document.getElementById(\"buy\").style.display = \"block\";\n              };\n            }\n        </script>\n        </body>\n      </html>\n"
      @dialog.add_action_callback("ready") do |_action, online|
        refresh(extension_license)
        unless online
          UI.messagebox("SketchUp is offline!")
        end
      end
      @dialog.add_action_callback("openLink") do |_action, link|
        UI.openURL(link)
      end
      @dialog.add_action_callback("action") do |_ac, action, license_key, email, online|
        unless online
          UI.messagebox("Need internet to #{action}!")
          next
        end
        case action
        when "Active"
          if license_key
            license_key = license_key.strip
          end
          unless check_license_format(license_key)
            UI.messagebox("Invalid License Key!")
            next
          end
          unless check_email_format(email)
            UI.messagebox("Invalid Email!")
            next
          end
          Licensing.activate(license_key) do |ex_license|
            if ex_license.licensed && ex_license.data["email"].downcase != email.downcase
              UI.messagebox("Invalid License Key or Email!")
              PLUGIN.extension_license = nil
              UI.start_timer(0.5, false) do
                PLUGIN.write_file(PLUGIN::CONFIG_FILE, ["", ""])
              end
              next
            end
            refresh(ex_license)
            if ex_license.licensed
              UI.messagebox("Activated!\nThanks for purchasing #{PLUGIN_NAME}.")
              checked!
            else
              UI.messagebox("Failed!")
            end
          end
        when "Deactivate"
          Licensing.deactivate(extension_license)
          Licensing.extension_license do |ex_license|
            refresh(ex_license)
            unless ex_license.licensed
              unchecked!
            end
          end
        end
      end
      @dialog.set_html(html)
      @dialog.center
      @dialog.show
    end
    def self.check_email_format(email)
      regex = /\A[\w+\-.]+@[a-z\d\-.]+\.[a-z]+\z/
      if email =~ regex
        true
      else
        false
      end
    end
    def self.check_license_format(license_key)
      if license_key.nil? || (license_key == "" || license_key.length != 35)
        return false
      end
      regex = /\A[0-9A-Za-z]{8}-[0-9A-Za-z]{8}-[0-9A-Za-z]{8}-[0-9A-Za-z]{8}\z/
      if license_key =~ regex
        true
      else
        false
      end
    end
    def self.checked!
      Sketchup.write_default(PLUGIN_NAME, "License Checked", true)
    end
    def self.unchecked!
      Sketchup.write_default(PLUGIN_NAME, "License Checked", false)
    end
    def self.checked?
      Sketchup.read_default(PLUGIN_NAME, "License Checked", false)
    end
    def self.product_url_id
      PLUGIN_NAME.downcase.gsub(" ", "_").gsub(/[^0-9a-z_]/, "_")
    end
    def self.remove_cogfig
      begin
        if checked?
          return false
        end
        unless PLUGIN.const_defined?(:CONFIG_FILE)
          return false
        end
        unless File.exist?(PLUGIN::CONFIG_FILE)
          return false
        end
        PLUGIN.write_file(PLUGIN::CONFIG_FILE, ["", ""])
        true
      rescue => _e
      end
    end
    remove_cogfig
    def self.refresh(ex_license)
      license = ex_license.licensed
      data = ex_license.data
      values = {:license => license, :message => data["message"], :full_name => data["full_name"], :email => data["email"], :license_key => data["license_key"]}
      @dialog.execute_script("setValues(#{values.to_json});")
    end
    def self.get_manager_info
      if PLUGIN.const_defined?(:TYPE_PACKAGE) && PLUGIN::TYPE_PACKAGE
        begin
          package = PLUGIN.const_get(:M_PACKAGE)
          [package::PLUGIN_NAME, package::LicenseUI]
        rescue
          [PLUGIN_NAME, self]
        end
      else
        [PLUGIN_NAME, self]
      end
    end
    def self.show_license_notification
      name, license_ui = get_manager_info
      message = "#{name} is unlicensed!\n\nTo activate or buy a license, click Yes. This will open the License Manager.\n\n🌐 https://curic.io\n📧 support@curic.io"
      if UI.messagebox(message, MB_YESNO) == IDYES
        license_ui.show
      else
      end
    end
  end
end
