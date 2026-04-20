module BoxC
  def foo
    puts "BoxC" + Ruby::Box.current.inspect
    super
  end
end
