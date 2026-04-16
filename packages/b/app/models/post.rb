class Post < Root.eval("ApplicationRecord")
  scope :filtered, -> { where(published: false) }

  def title_plus
    title + ":BoxB"
  end
end
