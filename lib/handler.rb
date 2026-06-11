# Handler interface (module)
# Responsibility: Define the contract that all handlers must implement
# All concrete handlers must include this module and implement handle(event)
module Handler
  def handle(event)
    raise NotImplementedError, "#{self.class} must implement handle(event)"
  end
end
