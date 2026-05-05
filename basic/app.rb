require_relative 'models/subject_interface'
require_relative 'models/subject'
require_relative 'models/observer_interface'
require_relative 'models/observer_a'
require_relative 'models/observer_b'

class App
  def initialize
    @subject = Subject.new
  end

  def call
    observer_a = ObserverA.new
    @subject.attach(observer_a)

    observer_b = ObserverB.new
    @subject.attach(observer_b)

    binding.irb
  end
end

App.new.call

