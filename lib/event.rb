# Event data class
# Responsibility: Store immutable event information
# Carries: type, description, duration, and auto-generated timestamp
class Event
  attr_reader :type, :description, :duration, :timestamp

  def initialize(type, description, duration = nil)
    @type = type
    @description = description
    @duration = duration
    @timestamp = Time.now
  end

  # Formatted string representation for handlers to consume
  def formatted_string
    time_str = @timestamp.strftime('%Y-%m-%d %H:%M')
    type_str = @type.upcase
    duration_str = @duration ? " (#{@duration} min)" : ""
    "[#{time_str}] #{type_str} — #{@description}#{duration_str}"
  end

  def to_s
    formatted_string
  end
end
