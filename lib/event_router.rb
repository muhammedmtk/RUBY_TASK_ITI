# EventRouter (Subject/Observable in Observer pattern)
# Responsibility: Orchestrate dispatch of events to all registered handlers
# Depends on Handler abstraction, NOT concrete implementations (Dependency Inversion)
class EventRouter
  def initialize
    @handlers = []
  end

  # Register a handler to receive events
  def register(handler)
    @handlers << handler
  end

  # Dispatch event to all registered handlers simultaneously
  def dispatch(event)
    @handlers.each { |handler| handler.handle(event) }
  end
end
