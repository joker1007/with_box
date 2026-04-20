module BoxB
  def foo = puts "BoxB" + Ruby::Box.current.inspect
end
