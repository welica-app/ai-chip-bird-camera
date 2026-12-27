# What the chip has to do

## The rule

A picture is a table of numbers, from 0 for black to 255 for white. For each new point, the chip takes 3 rows by 3 columns of the picture. It multiplies each number by its weight, which says how much the number counts:

| | | |
|---|---|---|
| 1 | 2 | 1 |
| 2 | 4 | 2 |
| 1 | 2 | 1 |

It adds up the nine results, divides by 16, and leaves out what is behind the decimal point.

## An example

| | | |
|---|---|---|
| 10 | 20 | 30 |
| 40 | 50 | 60 |
| 70 | 80 | 99 |

10 + 2 x 20 + 30 + 2 x 40 + 4 x 50 + 2 x 60 + 70 + 2 x 80 + 99 = 809. Divided by 16, that is 50.56. The new point is 50.

## Rows and columns

- We count from 0, as the code does. The first row is row 0.
- The new point at row 1, column 0 uses the numbers in rows 1, 2 and 3 and in columns 0, 1 and 2.
- So the new picture has two rows and two columns less than the old one. A picture that is 12 wide and 8 high gives 6 rows of 10 points.
- A picture file begins with its width and its height. The numbers start in the second line.

## How we count

- **Wrong point:** a point that is not exactly the number of the rule. There must be 0.
- **Read:** one number fetched from the main memory. A number that the chip has kept is not a read.
- **Tick:** one step of the clock. Each read takes one tick. Sending one finished point takes one more tick.

Fewer reads are better, and so are fewer ticks. But first of all, there must be 0 wrong points.
