The stopwatch counts up from 0 to 59 seconds, while the timer counts down from a user-selected value to zero.
Both counters have the ability to run, pause, and reset. The current value is displayed on the seven-segment display.

**Stopwatch Module:**
The stopwatch is a modulo-60 up-counter. It uses six bits because five bits would only allow us to represent
numbers from 0 to 31.

When the enable signal is high, the stopwatch increments by one on each rising clock edge. When the enable signal is low, the stopwatch
holds its current value.

Once the stopwatch reaches 59, the next enabled clock edge returns it to zero. We also use an asynchronous reset 
so that the stopwatch can immediately return to 0 without waiting for a clock edge.

**Timer Module:** 
The timer is a 6-bit down-counter that allows the user to load a starting value using the switches on the Basys3 board.

When the load signal is high, the timer stores the selected value on the next rising clock edge. When the load signal is low
and the enable signal is high, the timer decreases by one every second.

If the enable signal is low, the timer holds its current value. Once the timer reaches 0, it stops counting instead of wrapping
around.

The timer prioritizes reset first, load second, and then the enable signal.

**Clock Divider and Flip-Flops:**
The Basys3 board has a built-in clock that operates at 100 MHz. Since we want our stopwatch and timer to update
once every second, we use the provided clock divider to convert the 100 MHz clock into a 1Hz clock.

D flip-flops allow us to store the current state of the counters and update their values on the positive edge of the clock.
D flip-flops are especially useful for the timer because they allow us to load a specific value.

**Top Module:**
The top module connects the stopwatch timer, clock divider, and 7-segment display.

Switch 0 determines whether we are in stopwatch mode or timer mode. Switch 1 controls whether the selected counter 
is running or paused.

Switch 2 controls the timer's load operations, and switches 10 through 15 determine the starting value of the timers.

The center button resets both counters to zero.

A multiplexer selects which counter value is sent to the seven-segment display based on the selected mode. This allows us to switch between 
the stopwatch and timer while preserving their individual states when paused.
