module Observable
  def add_observer(observer)
    @observers = [] if @observers.nil?
    @observers << observer
  end

  def changed
    @changed = true
  end

  def notify_observers(obj, *args)
    if @changed
      @changed = false
      @observers.each do |observer|
        observer.update("Obj(id:#{obj.id}) Changed: #{args.join(' ')}")
      end
    end
  end
end
