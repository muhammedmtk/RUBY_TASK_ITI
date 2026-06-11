# LifeTrack Quick Start Guide

## Installation

### System Requirements
- Ruby 2.5+ (or higher)
- Standard Ruby libraries (no external gems required)

### Install Ruby

**macOS (Homebrew):**
```bash
brew install ruby
```

**Ubuntu/Debian:**
```bash
sudo apt-get update
sudo apt-get install ruby
```

**Windows:**
Download from [ruby-lang.org](https://www.ruby-lang.org/en/downloads/)

**Verify Installation:**
```bash
ruby --version
# Output: ruby X.X.X (YYYY-MM-DD revision XXXXX) [platform]
```

## Running the Application

```bash
cd lifetrack
ruby main.rb
```

## Usage Examples

### Example 1: Log a Work Session
```
Choose an option: 1
Work description: Code review on pull request
Duration (minutes): 45
[2026-06-11 14:51] WORK — Code review on pull request (45 min)
✓ Event logged to all outputs.
```

### Example 2: Log a Study Session
```
Choose an option: 2
Study description: Ruby design patterns deep dive
Duration (minutes): 90
[2026-06-11 15:40] STUDY — Ruby design patterns deep dive (90 min)
✓ Event logged to all outputs.
```

### Example 3: Log an Exercise Session
```
Choose an option: 3
Exercise description: Morning run in the park
Duration (minutes): 30
[2026-06-11 08:15] EXERCISE — Morning run in the park (30 min)
✓ Event logged to all outputs.
```

### Example 4: Log a Meal (Duration Optional)
```
Choose an option: 4
Meal description: Lunch with team
Duration (optional, press Enter to skip): 
Duration (minutes): 
[2026-06-11 12:00] MEAL — Lunch with team
✓ Event logged to all outputs.
```

### Example 5: Exit and View Statistics
```
Choose an option: 5
Thank you for using LifeTrack!

==================================================
EVENT STATISTICS
==================================================
Total events logged: 4
Total minutes: 165

Breakdown by type:
  WORK: 1 event(s), 45 minutes
  STUDY: 1 event(s), 90 minutes
  EXERCISE: 1 event(s), 30 minutes
  MEAL: 1 event(s), 0 minutes
==================================================
```

## Output Files

### events.log

After running the application and logging events, you'll find `events.log` in the `lifetrack` directory:

```
[2026-06-11 14:51] WORK — Code review on pull request (45 min)
[2026-06-11 15:40] STUDY — Ruby design patterns deep dive (90 min)
[2026-06-11 08:15] EXERCISE — Morning run in the park (30 min)
[2026-06-11 12:00] MEAL — Lunch with team
```

**Persistence:** This file is preserved between program runs. New events are appended.

## Testing the System

### Test 1: Simultaneous Dispatch
1. Log one event
2. Verify console shows the event
3. Verify `events.log` contains the event
4. Re-run program and verify stats remember the event

**Expected:** All three handlers receive the same event.

### Test 2: Data Persistence
1. Log 2 events
2. Exit (option 5)
3. Run program again: `ruby main.rb`
4. Exit immediately
5. Check `events.log` contains original 2 events

**Expected:** Stats shows 2 events on second run.

### Test 3: Input Validation
Try invalid inputs:
```
Choose an option: 6          # Invalid option → "Please choose 1-5"
Work description:            # Empty → "Description cannot be empty"
Duration (minutes): abc      # Non-number → "Please enter a valid integer"
Duration (minutes): -5       # Negative → "Please enter a positive number"
```

**Expected:** Each error triggers a retry prompt.

### Test 4: Event Type Formats
Check that event types display correctly in uppercase:
- WORK (not work or Work)
- STUDY (not study or Study)
- EXERCISE (not exercise or Exercise)
- MEAL (not meal or Meal)

**Expected:** All types in UPPERCASE in console and log file.

## Troubleshooting

### "Ruby command not found"
```bash
# Check if Ruby is installed
ruby --version

# If not, install Ruby:
# macOS: brew install ruby
# Ubuntu: sudo apt-get install ruby
# Windows: Download from ruby-lang.org
```

### "Permission denied" on events.log
```bash
# Check permissions
ls -la events.log

# Fix permissions if needed
chmod 644 events.log
```

### "No such file or directory" error
```bash
# Make sure you're in the lifetrack directory
cd lifetrack
ls -la          # Should show main.rb, lib/, README.md, etc.

# Then run
ruby main.rb
```

## Understanding the Architecture

Read these files to understand the design:

1. **[README.md](README.md)** — Complete system overview and SOLID assessment
2. **[SOLID_EVIDENCE.md](SOLID_EVIDENCE.md)** — Code snippets proving SOLID principles
3. **[VERIFICATION.md](VERIFICATION.md)** — Architecture verification and checklist

## File Descriptions

### Core Files
- **[lib/event.rb](lib/event.rb)** — Event data class (24 lines)
- **[lib/handler.rb](lib/handler.rb)** — Handler interface (6 lines)
- **[lib/event_router.rb](lib/event_router.rb)** — Router orchestrator (12 lines)

### Handlers
- **[lib/handlers/console_handler.rb](lib/handlers/console_handler.rb)** — Console output (9 lines)
- **[lib/handlers/file_handler.rb](lib/handlers/file_handler.rb)** — File logging (13 lines)
- **[lib/handlers/stats_handler.rb](lib/handlers/stats_handler.rb)** — Statistics (36 lines)

### Entry Point
- **[main.rb](main.rb)** — Menu loop and wiring (47 lines)

## Advanced: Extending with Your Own Handler

To add a custom handler (e.g., EmailHandler), follow these steps:

### 1. Create the Handler File
Create `lib/handlers/email_handler.rb`:
```ruby
require_relative '../handler'

class EmailHandler
  include Handler
  
  def initialize(email_address)
    @email = email_address
  end
  
  def handle(event)
    # Your email logic here
    puts "Email sent to #{@email}: #{event.formatted_string}"
  end
end
```

### 2. Wire It in main.rb
Add these lines after other handler initialization:
```ruby
require 'handlers/email_handler'
email_handler = EmailHandler.new('user@example.com')
router.register(email_handler)
```

### 3. Test It
Run the program and log an event. Your email handler will receive it automatically.

**Note:** No modifications to Event, Handler, or EventRouter classes needed! ✓

## Key Features

✓ **Event Types:** Work, Study, Exercise, Meal
✓ **Multiple Outputs:** Console + File + Statistics simultaneously
✓ **Validation:** Duration must be positive; description required
✓ **Persistence:** Events logged to file survive program restart
✓ **Statistics:** Automatic breakdown by type on exit
✓ **Extensible:** Add new handlers without modifying core code
✓ **SOLID Design:** Production-grade architecture

## Questions?

Refer to the comprehensive documentation:
- **Architecture & Design Decisions:** [README.md](README.md)
- **SOLID Principles Evidence:** [SOLID_EVIDENCE.md](SOLID_EVIDENCE.md)
- **Verification Checklist:** [VERIFICATION.md](VERIFICATION.md)

---

**Happy event logging!** 🚀
