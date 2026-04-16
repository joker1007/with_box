# Load the Rails application.
require_relative "application"

# Initialize the Rails application.
Rails.application.initialize!

if Ruby::Box.main == Ruby::Box.current
  A = Ruby::Box.new
  A.require_relative "boot"

  A.eval <<~RUBY
    require "active_model/railtie"
    require "active_record/railtie"
    require "action_controller/railtie"
    Root = Ruby::Box.main
    Bundler.require(*Root::Rails.groups)
    # loader = Zeitwerk::Loader.new
    # loader.push_dir(File.expand_path("./packages/a/app/models", __dir__))
    # loader.setup
  RUBY
  A.require Rails.root.join("packages/a/app/controllers/posts_controller")


  B = Ruby::Box.new
  B.require_relative "boot"

  B.eval <<~RUBY
    require "active_model/railtie"
    require "active_record/railtie"
    require "action_controller/railtie"
    Root = Ruby::Box.main
    Bundler.require(*Root::Rails.groups)
    # loader = Zeitwerk::Loader.new
    # loader.push_dir(File.expand_path("./packages/a/app/models", __dir__))
    # loader.setup
  RUBY
  B.require Rails.root.join("packages/b/app/controllers/posts_controller")
end
