# Part 3

## Hana's idea

"The line is on the left, and the left is always the brightest side. The sky is there. I think that the numbers are simply too big for the chip."

Your own picture is `pictures/mine.txt`, 5 wide and 5 high. It is bright too, and `new.v` makes wrong points in it. Try that first. Then write new numbers into it, all of them below 50. Leave the size as it is.

Do not write the same number everywhere. On a grey wall, a wrong place looks just like the right one.

## The trace

`vvp cam +picture=pictures/small.txt +trace=1` shows 20 ticks, from tick 1. Change the 1 to start somewhere else. The lines look like this (from another picture):

```
tick  9  reads row 2, column 2:  80    total before: 640
tick 10  sends point row 0, column 0: 45    right: 45
```

At tick 9 the chip fetched the number 80. The sum so far was 640. At tick 10 it sent a finished point.

An `x` in place of a number means that the simulator does not know the number yet. At the very start of a picture this is normal, because the chip has kept nothing so far.

## The assistant

Open an AI assistant, such as Gemini or ChatGPT. Paste no names and nothing private. Fill in the gaps and send this:

> I test a simulated chip that filters pictures. The rule: each new point is a sum of 3 rows by 3 columns, with the weights 1 2 1, 2 4 2, 1 2 1, divided by 16. The chip keeps some numbers inside, so that it fetches fewer from the memory. The first wrong point is at tick __, row __, column __. The chip says __, right is __. These rows are right: __. Tell me the one cause that you think is most likely, in two sentences. Then tell me what I would see in a list of all reads if you are right, and what if you are wrong.

It may be right or wrong. Only the trace can tell you.

**Without an assistant,** test this reply in its place, and write in your logbook that you used it:

> "The most likely cause is that the total is not set back to 0 when a new row begins, so an old sum is added to the new point. If I am right, the total before the first read of the row is above 0. If I am wrong, it is 0."

## Four things in the code

`reg [7:0] shelf [0:2];` makes three places, `shelf[0]`, `shelf[1]` and `shelf[2]`. Each one keeps a number from 0 to 255.

`x = a ? b : c;` means: if `a` is true take `b`, else take `c`.

`x <= 5;` puts 5 into `x` at the end of this tick.

`assign a = b;` means that `a` always follows `b`.
