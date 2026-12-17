/*
* Purpose: Implements the Align Columns task, see
           https://rosettacode.org/wiki/Align_columns
* Author: unknown, unknown
* Changed/edited: Matt Ferlita, 2026-12-17
*/

text = .Array~of("Given$a$text$file$of$many$lines,$where$fields$within$a$line$", -
                 "are$delineated$by$a$single$'dollar'$character,$write$a$program", -
                 "that$aligns$each$column$of$fields$by$ensuring$that$words$in$each$", -
                 "column$are$separated$by$at$least$one$space.", -
                 "Further,$allow$for$each$word$in$a$column$to$be$either$left$", -
                 "justified,$right$justified,$or$center$justified$within$its$column.")

columns = 0
parsedText = .Array~new
-- split each line of text into words and figure out how many columns we need
loop line over text
   parsedLine = line~makeArray("$")
   parsedText~append(parsedLine)
   columns = MAX(columns, parsedLine~items)
end

-- now figure out how wide we need to make each column
columnWidths = .Array~new(columns)
lineLength = 0
loop i = 1 to columns
   width = 0
   loop line over parsedText
      word = line[i]
      if word \== .nil then
         width = MAX(width, word~length)
   end
   columnWidths[i] = width
   -- keep track of the total width, including space for a separator
   lineLength += width + 1
end

say
say "Align left:"
say "-"~copies(lineLength)

out = .mutableBuffer~new(lineLength)
loop line over parsedText
   -- mutable buffers are more efficient than repeated string concats
   -- reset the working buffer to zero
   out~setBufferSize(0)
   loop col = 1 to line~items
      word = line[col]
      if word == .nil then
         word = ""
      out~append(word~left(columnWidths[col]))
      if col < line~items then
         out~append(" ")
   end
   say out~string
end

say
say "Align right:"
say "-"~copies(lineLength)

loop line over parsedText
   -- mutable buffers are more efficient than repeated string concats
   -- reset the working buffer to zero
   out~setBufferSize(0)
   loop col = 1 to line~items
      word = line[col]
      if word == .nil then
         word = ""
      out~append(word~right(columnWidths[col]))
      if col < line~items then
         out~append(" ")
   end
   say out~string
end

say
say "Align center:"
say "-"~copies(lineLength)

loop line over parsedText
   -- mutable buffers are more efficient than repeated string concats
   -- reset the working buffer to zero
   out~setBufferSize(0)
   loop col = 1 to line~items
      word = line[col]
      if word == .nil then
         word = ""
      out~append(word~center(columnWidths[col]))
      if col < line~items then
         out~append(" ")
   end
   say out~string
end
