class ObserverA < ObserverInterface
  def update(subject)
    puts 'ConcreteObserverA: Reacted to the event'# if subject.state < 3
  end
end