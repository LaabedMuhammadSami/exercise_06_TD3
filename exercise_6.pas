//-We include the two functions from their files, num_digits.pas first, then
// shift.pas, because shift uses num_digits and Pascal needs a function to be
// declared before it is used.
//-We use the units crt (for ReadKey) and math (for power, used in shift.pas).
//-We repeat the following until the user presses Escape:
// -We ask the user for a valid input: an integer N strictly greater than 0
//  (we keep asking while N <= 0).
// -We save N in a copy _N, so that N stays intact for the final message.
// -We ask the user for a valid input: a number of shifts k greater than or
//  equal to 0 (we keep asking while k < 0).
// -For i going from 1 to k we set _N to shift(_N).
// -We display N, k and the final value of _N.
//-ReadKey waits for a key: Escape (chr(27)) quits, any other key starts a new round.

program exercise_6;
//Made by Laabed Mohammed Sami.
//A program that shift a positive integer N k times.

uses crt, math;

{$i num_digits.pas}
{$i shift.pas}

//Initializing variables
var
    N, _N, k, i: int64;

begin
    N := 0;
    k := -1;

    repeat
        writeln('-----------------------------------------------');

        //Asking user for a valid input N.
        while(N <= 0) do 
            begin
                write('Enter a non null positive integer N: ');
                readln(N);
            end;

        _N := N;
        
        //Asking user for a valid input k.
        while(k < 0) do
            begin
                write('Enter the number of shifts to be done a positive integer k: ');
                readln(k);
            end;

        //Shifting N to the right k times.
        for i:= 1 to k do _N := shift(_N);

        writeln('   ', 'The result of shifting ', N, ' ', k, ' times is: ', _N);
    until (ReadKey = chr(27));
end.