require_relative '../handler'

# ConsoleHandler (Concrete Observer/Strategy)
# Responsibility: Print formatted events to STDOUT only
class ConsoleHandler
  include Handler

  def handle(event)
    puts event.formatted_string
  end
end
