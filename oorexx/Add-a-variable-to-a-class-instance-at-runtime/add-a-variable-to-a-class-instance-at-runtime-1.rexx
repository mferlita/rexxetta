/*
* Purpose: implements Add a Variable to a Class Instance at Runtime task, see
*     https://rosettacode.org/wiki/Add_a_variable_to_a_class_instance_at_runtime
* Author: unknown, unknown
* Changed/edited: Matt Ferlita, 2026-12-03
*/

dynVar = .DynamicVar~new
dynVar~foo = 123
say dynVar~foo

dynVar2 = .DynamicVar2~new
dynVar2~bar = "Fred"
say dynVar2~bar

/* Directives */

/*
* A class that allows dynamic variables. Since this is a mixin, this
* capability can be added to any class using multiple inheritance
*/
::class DynamicVar mixinclass object

::method init
   expose variables
   variables = .Directory~new

/*
* The UNKNOWN method is invoked for all unknown messages. We turn this into
* either an assignment or a retrieval for the desired item.
*/
::method unknown
   expose variables
   use strict arg messageName, arguments

   -- Assignment messages end with '=', which tells us what to do.
   if messageName~right(1) == '=' then
      do
         variables[messageName~left(messageName~length - 1)] = arguments[1]
      end
   else
      do
         return variables[messageName]
      end
--------------------------------------------------------------------------------
/*
* This class is not a direct subclass of DynamicVar, but mixes in the
* functionality using multiple inheritance.
*/
::class DynamicVar2 inherit DynamicVar

::method init
   /*
   * mixin init methods are not automatically invoked, so we must explicitly
   * invoke this.
   */
   self~init:.DynamicVar
