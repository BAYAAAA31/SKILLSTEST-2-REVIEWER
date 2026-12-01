
% Part 4: find() function

% this function tells matlab the positions of which element satisfies a
% particular condition

arr = [1, 4, 6, 7, 2, 3, 8, 5, 9, 0]

find(arr > 3)

% the function checks every element in the vector if its greater than 3.
% it returns the index position of the element that satisfies the condition

arr(find(arr > 3))
% this function first gets the index position of each element that
% satisfies the condition, then returns the actual value of each index
% position,

% expected output: 

% ans =
% 2     3     4     7     8     9

% ans =

% 4     6     7     8     5     9


% Part 5: conditional statements

% if statement

x = input('enter number: ');

if x > 69
    
    disp('congrats boy pasado ka')

else

    disp('nt lang gagi')

end

% if you more than 2 possible conditions, use elseif

y = input('enter number: ');

if y > 0

    disp('that shi a positive number twin')

elseif y == 0

    disp('thats a zero twin')

elseif y < 0 

    disp('that shi a negative number twin')

end

%{
Operator | Meaning                  | Example
---------|--------------------------|---------
>        | Greater than             | x > 5
<        | Less than                | x < 5
>=       | Greater than or equal    | x >= 5
<=       | Less than or equal       | x <= 5
==       | Equal to                 | x == 5
~=       | Not equal to             | x ~= 5
%}


%{
Logical operators

Operator | Meaning
---------|-----------------------------------
&&       | Logical AND (scalar conditions)
||       | Logical OR (scalar conditions)
~        | NOT
&        | Element-wise AND
|        | Element-wise OR

For the typical scalar if condition, you will commonly use &&, ||, and ~.
%}

% Part 6: looping statements

% A for loop repeats instructions a predetermined number of times,
% usually by iterating through a sequence of values.

% for variable = sequence
    %statements
    %end

% correct syntax of a for loop

summation = 0;

for n = 1:30
    summation = summation + 6 / (n + 5)^2 - 4
end

% variable - self explanatory
% sequence - start:stop of the loop
% statements - body of the loop
% end - ends the loop after the sequence is satisfied

