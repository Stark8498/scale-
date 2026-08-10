name = "world"
msg = "hello #{name}!"
rx = /^#{name}$/i
a[0] += 2
obj.count += 3
x ||= 10
a, b, *rest = [1, 2]
begin
  risky()
rescue IOError => e
  warn(e)
rescue StandardError
  puts("bad")
else
  ok()
end
z = a + b * c
q = (a + b) * c
