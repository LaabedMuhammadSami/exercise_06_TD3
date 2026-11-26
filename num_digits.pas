//Counting the number of digits of a number.
//-We use a function called num_digits which purpose is to count the digits of
// an integer n.
//-We set the result to 0.
//-While n > 0 we will:
// -Increment the result by 1 (we have counted one digit).
// -Set n to n div 10 (this removes the last digit).
//-When n reaches 0 all the digits have been removed, so the result is the
// number of digits (e.g. 1234 -> 123 -> 12 -> 1 -> 0 gives 4).

function num_digits(n: int64):integer;
    begin
        num_digits := 0;

        while(n > 0) do
            begin
                num_digits := num_digits + 1;
                n := n div 10;
            end;
    end;