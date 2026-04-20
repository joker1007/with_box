A = Ruby::Box.new
A.require_relative "box_a"

B = Ruby::Box.new
B.require_relative "box_b"
pp B.methods

C = Ruby::Box.new
C.require_relative "box_c"

class Foo
  prepend A::BoxA
  include B::BoxB
  include C::BoxC

  def foo
    puts "Main" + Ruby::Box.current.inspect
    super
  end
end

Foo.new.foo
