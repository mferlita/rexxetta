/*
* Purpose: implements the Active Object task, see
*          https://rosettacode.org/wiki/Active_object
* Author: unknown, unknown
* Changed/edited: Matt Ferlita, 2026-12-03
*/

integrator = .Integrator~new(.Routines~Sine) -- start the integrator function
call SysSleep 2
integrator~input = .Routines~Zero            -- update the integrator function
call SysSleep .5

say integrator~output

integrator~stop -- terminate the updater thread

/* Directives */

::requires "rxmath" library

/*
* k = integrand (function to integrate)
* s = accumalated integral value
* t = elapsed time (seconds)
*/

::routine Zero
   return 0

::routine Sine
   use arg t
   return RxCalcSin(RxCalcPi() * t)
--------------------------------------------------------------------------------
::class Integrator

-- a write-only attribute setter (this is GUARDED)
::attribute input SET
   expose k lastT lastS
   self~update       -- update current values
   use strict arg k  -- update the call function to the provided value
   lastT = 0
   lastS = k~call(0) -- and update to the zero value

-- the output function...returns current calculated value
::attribute output GET
   expose s
   return s

::method init
   expose stopped start s lastS lastT k
   use strict arg k
   stopped = .false
   start = .DateTime~new -- initial time stamp
   s = 0
   lastS = 0
   lastT = 0
   self~input = k
   self~start

-- spin off a new thread and start updating. Note, this method is unguarded
-- to allow other threads to make calls
::method start unguarded
   expose stopped

   reply -- this spins this method invocation off onto a new thread

   do while \stopped
      call SysSleep .1
      self~update -- perform the update operation
   end

-- turn off the thread. Since this is unguarded, it can be called anytime,
-- anywhere
::method stop unguarded
   expose stopped
   stopped = .true

-- perform the update. Since this is a guarded method, the object start is
-- protected.
::method update
   expose start s lastS t lastT k

   numeric digits 20 -- give a lot of precision

   current = .DateTime~new
   t = (current - start)~totalSeconds
   newS = k~call(t) -- call the input function
   s += (lastS + newS) * (t - lastT) / 2
   lastT = t
   lastS = newS
   say "new value is " || s
