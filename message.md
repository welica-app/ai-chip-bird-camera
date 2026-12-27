# A message from Leila

Hello, and welcome to the chip team!

Your first job is a strange one. You know our camera for bird feeders. It has to live through the winter on one battery. The chip inside makes every picture calm, before an AI program looks for the bird. This small sum, nine numbers for every point, is also a basic step in many AI programs that look at pictures.

Most of the battery goes into fetching numbers from the main memory. One trip there costs far more than adding two numbers. So Mateo changed the way the chip fetches them. His test is `pictures/first.txt`, and it shows 0 wrong points.

Then Hana sent me this: "What is this line? It runs down the left side, in every picture."

Please find out where the line comes from, and repair it. And count again what the new chip really saves. I would like to know that before we build a hundred thousand of them.

Leila

## What each version is meant to do

This is from Mateo's notes.

- **`old.v`** fetches nine numbers for every point: three columns of three. Then it forgets them.
- **`new.v`** fetches nine numbers for the first point of a row. After that, two of the three columns are the same as for the point before. So it keeps those two, and fetches only one new column, three numbers, for every other point of the row.

Mateo, Hana and the camera are made up.
