#!/usr/bin/env ruby

# Load all required classes
$LOAD_PATH.unshift(File.join(__dir__, 'lib'))

require 'event'
require 'handler'
require 'event_router'
require 'handlers/console_handler'
require 'handlers/file_handler'
require 'handlers/stats_handler'

# =====================================================
# LifeTrack CLI Application
# Responsibility: Menu loop and event wiring
# =====================================================

# Initialize the event router (Subject/Observable)
router = EventRouter.new

# Initialize handlers (Observers/Strategies)
console_handler = ConsoleHandler.new
file_handler = FileHandler.new('events.log')
stats_handler = StatsHandler.new

# Register all handlers with the router
router.register(console_handler)
router.register(file_handler)
router.register(stats_handler)

# Display stats summary on exit (at_exit hook)
at_exit do
  stats_handler.summary
end

# Event type constants
WORK = 'work'
STUDY = 'study'
EXERCISE = 'exercise'
MEAL = 'meal'

# =====================================================
# Helper Methods
# =====================================================

def get_positive_integer(prompt)
  loop do
    print prompt
    input = gets.chomp
    begin
      value = Integer(input)
      if value > 0
        return value
      else
        puts "Error: Please enter a positive number."
      end
    rescue ArgumentError
      puts "Error: Please enter a valid integer."
    end
  end
end

def get_non_empty_string(prompt)
  loop do
    print prompt
    input = gets.chomp
    if input.strip.empty?
      puts "Error: Description cannot be empty."
    else
      return input
    end
  end
end

# =====================================================
# Menu Loop
# =====================================================

loop do
  puts "\n" + "=" * 50
  puts "LifeTrack — Event Logger"
  puts "=" * 50
  puts "1. Log a work session"
  puts "2. Log a study session"
  puts "3. Log an exercise session"
  puts "4. Log a meal"
  puts "5. Exit"
  puts "=" * 50

  print "Choose an option: "
  choice = gets.chomp

  case choice
  when '1'
    description = get_non_empty_string("Work description: ")
    duration = get_positive_integer("Duration (minutes): ")
    event = Event.new(WORK, description, duration)
    router.dispatch(event)
    puts "✓ Event logged to all outputs."

  when '2'
    description = get_non_empty_string("Study description: ")
    duration = get_positive_integer("Duration (minutes): ")
    event = Event.new(STUDY, description, duration)
    router.dispatch(event)
    puts "✓ Event logged to all outputs."

  when '3'
    description = get_non_empty_string("Exercise description: ")
    duration = get_positive_integer("Duration (minutes): ")
    event = Event.new(EXERCISE, description, duration)
    router.dispatch(event)
    puts "✓ Event logged to all outputs."

  when '4'
    description = get_non_empty_string("Meal description: ")
    puts "Duration (optional, press Enter to skip): "
    print "Duration (minutes): "
    input = gets.chomp
    duration = input.empty? ? nil : begin
      Integer(input) > 0 ? Integer(input) : nil
    rescue ArgumentError
      nil
    end
    event = Event.new(MEAL, description, duration)
    router.dispatch(event)
    puts "✓ Event logged to all outputs."

  when '5'
    puts "\nThank you for using LifeTrack!"
    break

  else
    puts "Error: Invalid option. Please choose 1-5."
  end
end
