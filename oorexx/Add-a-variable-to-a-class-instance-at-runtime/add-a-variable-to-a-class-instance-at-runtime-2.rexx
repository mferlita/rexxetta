/*
* Purpose: implements Add a Variable to a Class Instance at Runtime task, see
*     https://rosettacode.org/wiki/Add_a_variable_to_a_class_instance_at_runtime
* Author: unknown, unknown
* Changed/edited: Matt Ferlita, 2026-12-03
*/

dynVar = .DynamicVar~new
dynVar~foo = 123
say dynVar~foo

/* Directives */

/*
* a class that allows dynamic variables.  Since this is a mixin, this
* capability can be added to any class using multiple inheritance
*/
::class DynamicVar MIXINCLASS object

/*
* The unknown method will get invoked any time an unknown method is used. This
* UNKNOWN method will add attribute methods for the given name that will be
* available on all subsequent uses.
*/
::method unknown
   use strict arg messageName, arguments

   -- Check for an assignment or fetch, and get the proper method name
   if messageName~right(1) == "=" then
      variableName = messageName~left(messageName~length - 1)
   else
      variableName = messageName

   /*
   * Define a pair of methods to set and retrieve the instance variable. These
   * are created at the object scope
   */
   self~setMethod(variableName, "expose" variableName"; return" variableName)
   self~setMethod(variableName"=", "expose" variableName"; use strict arg value;" variableName "= value")

   /*
   * Reinvoke the original message. This will now go to the dynamically added
   * methods
   */
   forward to(self) message(messageName) arguments(arguments)
