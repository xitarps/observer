class User
  include Observable

  attr_reader :id, :name, :level

  @@id = 0

  def initialize(name, level)
    @id = (@@id += 1)
    @name = name
    @level = level
    add_observer(Log)
  end

  def name=(text)
    @name = text
    changed
    notify_observers([self, 'name', name])
  end

  def level=(text)
    @level = text
    changed
    notify_observers([self, 'level', level])
  end
end
