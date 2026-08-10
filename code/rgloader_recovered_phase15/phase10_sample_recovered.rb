def old_name; 1; end
alias new_name old_name
undef old_name
while gets
  process_line()
end
begin
  tick()
end while keep_going
until done
  tick()
end
unless ready
  prepare()
end
if a
  one()
elsif b
  two()
else
  three()
end
Demo = Object unless defined?(Demo)
__rgloader_dmethod__ = ->(x) { x }
__rgloader_bmethod__ = ->(x) { x }
