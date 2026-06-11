require_relative '../handler'

# StatsHandler (Concrete Observer/Strategy - Custom Handler)
# Responsibility: Track event statistics internally, display summary on program exit
class StatsHandler
  include Handler

  def initialize
    @events = []
  end

  def handle(event)
    # Store event data internally (do NOT print yet)
    @events << event
  end

  # Called at program exit to display summary statistics
  def summary
    return if @events.empty?

    puts "\n" + "=" * 50
    puts "EVENT STATISTICS"
    puts "=" * 50

    total_events = @events.length
    total_duration = @events.sum { |e| e.duration || 0 }

    puts "Total events logged: #{total_events}"
    puts "Total minutes: #{total_duration}"
    puts "\nBreakdown by type:"

    breakdown = @events.group_by(&:type)
    breakdown.each do |type, events|
      count = events.length
      duration = events.sum { |e| e.duration || 0 }
      puts "  #{type.upcase}: #{count} event(s), #{duration} minutes"
    end

    puts "=" * 50
  end
end
