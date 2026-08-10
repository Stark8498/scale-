name = 'x'
msg = "hello #{name}!"
rx = /^#{name}$/i
a = [1]
a[0] += 2
obj = Struct.new(:count).new(0)
obj.count += 3
x ||= 10
a1, b1, *rest = [1,2,3]
begin
  risky
rescue IOError => e
  warn(e)
rescue StandardError
  puts('bad')
else
  puts('ok')
end
z = 1 + 2 * 3
q = (1 + 2) * 3
