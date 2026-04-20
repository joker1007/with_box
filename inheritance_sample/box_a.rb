module BoxA
  def foo
    puts "BoxA" + Ruby::Box.current.inspect
    super
  end
end
