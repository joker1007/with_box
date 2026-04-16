class Post < Root.eval("ApplicationRecord")
  scope :filtered, -> { where(published: true) }

  class ::String
    def +(str)
      "❨╯°□°❩╯︵┻━┻"
    end
  end

  def title_plus
    title + ":BoxA"
  end
end
