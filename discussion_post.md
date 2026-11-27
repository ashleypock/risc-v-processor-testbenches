# Lab 4 Potential Solution to Incorrect ALU Output (Lowkey Long Title)

Yo for lab 4, if any of you guys were getting 0, 1, 0, 2, and so on for your ALU output like this: 

![Lab 4 Incorrect Waveform](photos/lab4IncorrectWaveform.png)

Here's a potential solution for y'all. If your guys overall implementation of your modules is correct, consider checking your MUX module. Personally, I was using this syntax for my output before: 

`(~[selection line] & [first option]) | ([selection line] & [second option])`

The problem with this syntax is that the first and second options are 32 bits, while the selection line is only one bit. As a result, when the primitive AND operator is used on 32 bit and 1 bit operands, it will only compare the least significant bits (LSB) rather than comparing 32 bits. To solve this, you can use a conditional operator for your output like this: 

`[selection line] ? [second option] : [first option]` 

This syntax should also work as well: 

`~[selection line] ? [first option] : [second option]`

This works because rather than comparing bits, it's simply checking if the selection line is set to 0 or 1, setting the output to the correct option accordingly. 

This should produce a waveform output similar to this: 

![Lab 4 Correct Waveform](photos/lab4CorrectWaveform.png)

And if you're wondering, it's alright for your i variable to be X instead of what's shown in the Lab 4 Instructions if you're using a for loop to reset your registers to 0 (Source: Professor [professor name] [pronoun]self). 

P.S. Lowkey had to attend office hours to get this figured out, but hope this helps peoples out. Let me know if you guys got any questions. Enjoy your 3 day weekend! :D