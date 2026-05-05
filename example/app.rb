# require_relative 'models/modules/observable'
require 'observer'
require_relative 'models/log'
require_relative 'models/user'

class App
  def initialize
    # @observer = Observer.new
  end

  def call
    user = User.new('xita', 'admin')
    
    binding.irb
    # user.name = 'batata'
    # user.level = 'user'
  end
end

App.new.call

