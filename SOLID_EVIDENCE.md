# SOLID PRINCIPLES — Code Evidence & References

## Single Responsibility Principle (S)

### Event Class — Stores data only
**File:** [lib/event.rb](lib/event.rb)
```ruby
class Event
  attr_reader :type, :description, :duration, :timestamp

  def initialize(type, description, duration = nil)
    @type = type
    @description = description
    @duration = duration
    @timestamp = Time.now
  end
  
  # Only responsibility: provide formatted representation
  def formatted_string
    # ...formatting logic...
  end
end
```
**Changes only if:** Event data structure changes

---

### ConsoleHandler — Prints only
**File:** [lib/handlers/console_handler.rb](lib/handlers/console_handler.rb)
```ruby
class ConsoleHandler
  include Handler

  def handle(event)
    puts event.formatted_string
  end
end
```
**Changes only if:** Console output format changes

---

### FileHandler — File I/O only
**File:** [lib/handlers/file_handler.rb](lib/handlers/file_handler.rb)
```ruby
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
```
**Changes only if:** File I/O strategy changes

---

### EventRouter — Orchestration only
**File:** [lib/event_router.rb](lib/event_router.rb)
```ruby
class EventRouter
  def initialize
    @handlers = []
  end

  def register(handler)
    @handlers << handler
  end

  def dispatch(event)
    @handlers.each { |handler| handler.handle(event) }
  end
end
```
**Changes only if:** Dispatch strategy changes

---

### main.rb — Menu flow only
**File:** [main.rb](main.rb)
- Menu presentation
- User input collection
- Event creation
- Router wiring
- **No business logic, no handler logic, no data transformation**

---

## Open/Closed Principle (O)

### OPEN for Extension: Add New Handler

Create `lib/handlers/new_handler.rb` without modifying:
- ✓ Event class
- ✓ Handler interface
- ✓ EventRouter class
- ✓ Any existing handlers

Example: Adding EmailHandler

```ruby
# NEW FILE: lib/handlers/email_handler.rb
require_relative '../handler'

class EmailHandler
  include Handler
  
  def initialize(email_address)
    @email = email_address
  end
  
  def handle(event)
    # Send email with event details
  end
end
```

Then in main.rb, add only:
```ruby
require 'handlers/email_handler'
router.register(EmailHandler.new('user@example.com'))
```

**No existing files touched.** ✓ Closed for modification.

---

## Liskov Substitution Principle (L)

### Interchangeable Handlers

In EventRouter's dispatch method:
**File:** [lib/event_router.rb](lib/event_router.rb)
```ruby
def dispatch(event)
  @handlers.each { |handler| handler.handle(event) }
end
```

No special cases, no type checks, no if-statements based on handler type.

**Result:** Any handler can replace any other without modification.

### Verification Test in main.rb

Original:
```ruby
router.register(console_handler)
router.register(file_handler)
router.register(stats_handler)
```

Modified (handler order changed):
```ruby
router.register(file_handler)
router.register(stats_handler)
router.register(console_handler)
```

**Expected:** Program behavior identical regardless of order. ✓

---

## Interface Segregation Principle (I)

### Handler Interface — Single, Focused Method
**File:** [lib/handler.rb](lib/handler.rb)
```ruby
module Handler
  def handle(event)
    raise NotImplementedError, "#{self.class} must implement handle(event)"
  end
end
```

**Characteristics:**
- ONE method only
- No handler forced to implement unused methods
- Clear, minimal contract
- Every concrete handler uses this method

### What NOT in the interface:
```ruby
# ✗ NOT in interface (would violate ISP):
# - def validate_input
# - def write_to_database
# - def send_notification
# - def format_output

# ✓ ONLY in interface:
# - def handle(event)
```

Every handler implements exactly what it needs.

---

## Dependency Inversion Principle (D)

### EventRouter Depends on Abstraction
**File:** [lib/event_router.rb](lib/event_router.rb)
```ruby
class EventRouter
  def register(handler)
    @handlers << handler  # Depends on abstract "handler" parameter
  end

  def dispatch(event)
    @handlers.each { |handler| handler.handle(event) }  # Generic call
  end
end
```

**No imports of concrete handlers.** ✓

---

### Concrete Handlers Depend on Abstraction
**File:** [lib/handlers/console_handler.rb](lib/handlers/console_handler.rb)
```ruby
class ConsoleHandler
  include Handler  # Depends on Handler (abstraction)
  # Does NOT depend on EventRouter ✓
  # Does NOT know about other handlers ✓
end
```

**Dependency Direction:**
```
ConsoleHandler ──┐
FileHandler      ├──→ Handler (abstraction)
StatsHandler ────┤      ▲
                 │      │
                 └─── EventRouter
```

Not:
```
❌ EventRouter → ConsoleHandler (WRONG!)
❌ EventRouter → FileHandler (WRONG!)
```

---

### Verification: Zero Handler References in Router

**Test Command:**
```bash
grep -i "ConsoleHandler\|FileHandler\|StatsHandler" lib/event_router.rb
```

**Expected Result:**
```
(empty output — zero matches)
```

**Why this proves DIP:**
- If EventRouter imported `ConsoleHandler`, the grep would find it
- If EventRouter checked handler types, the grep would find class names
- The absence of these names proves inversion of dependencies ✓

---

## Pattern: Observer

**Subject:** EventRouter
- Maintains list of observers (@handlers)
- Notifies all observers when event occurs (dispatch)
- Doesn't know concrete observer types

**Observers:** Handlers (ConsoleHandler, FileHandler, StatsHandler)
- React to subject's notifications
- Implement common interface (handle method)
- Can be added/removed without affecting subject

**Event:** Event object
- Carries state change information
- Subject passes to all observers

**Result:** Loose coupling, high cohesion. Handlers completely independent. ✓

---

## Pattern: Strategy

**Context:** EventRouter
- Holds collection of strategies (@handlers)
- Executes each strategy (handler.handle)

**Concrete Strategies:**
- ConsoleHandler: "print to console" strategy
- FileHandler: "write to file" strategy
- StatsHandler: "accumulate statistics" strategy

**Interchangeability:** Can swap strategies without changing context:
```ruby
router.register(ConsoleHandler.new)      # Strategy A
# Later:
router.register(EmailHandler.new(email)) # Strategy B (different implementation)
# Router executes without modification ✓
```

---

## Summary: SOLID by Design

| Principle | Location | Evidence |
|-----------|----------|----------|
| **S** | Every class | Single reason to change visible in code |
| **O** | main.rb only | New handlers = new file, no core changes |
| **L** | event_router.rb | No type-checking, all handlers interchangeable |
| **I** | handler.rb | ONE method in interface, no fat classes |
| **D** | event_router.rb | ZERO handler class name references |

**All principles embedded in architecture, not just talked about.** ✓
