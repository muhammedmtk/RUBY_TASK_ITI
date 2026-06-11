require_relative '../handler'

# FileHandler (Concrete Observer/Strategy)
# Responsibility: Append formatted events to log file only
class FileHandler
  include Handler

  def initialize(filepath = 'events.log')
    @filepath = filepath
  end

  def handle(event)
    File.open(@filepath, 'a') do |file|
      file.puts(event.formatted_string)
    end
  end
end
