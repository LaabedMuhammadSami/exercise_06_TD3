//Shifting a number by one index (moving its left most digit to the right end).
//-We use a function called shift which purpose is to move the left most digit
// of an integer n to the right end (e.g. 1234 becomes 2341).
//-It depends on num_digits, so num_digits.pas must be included before it.
//-We compute the left most digit:
// -left_most_digit = n div 10^(num_digits(n) - 1)
//  (e.g. 1234 div 10^3 = 1).
//-We remove it from n:
// -n - left_most_digit * 10^(num_digits(n) - 1)
//  (e.g. 1234 - 1 * 1000 = 234).
//-We multiply what is left by 10 to free the last position (234 * 10 = 2340).
//-We add left_most_digit to fill that position (2340 + 1 = 2341).
//-The unit `math` is needed here for the function power, and trunc converts
// its real result back to an integer.
//-Special case: if the digit after the left most one is 0 (e.g. 1023 gives 0231),
// the zero is lost and the result is 231, so the next shift works on one digit less.

function shift(n: int64): int64;
    var
        left_most_digit: integer;

    begin
        shift := 0;

        left_most_digit := n div trunc(power(10, num_digits(n) - 1));

        shift := (n - left_most_digit * trunc(power(10, num_digits(n) - 1))) * 10 + left_most_digit;
    end;