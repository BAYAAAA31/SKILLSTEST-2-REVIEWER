% module 6 - matlab programming using editor window 

% since we have been basically already using the editor window na, i think
% we'll just skip to inputs in script files


% Part 1: Inputs in script files

% there are three methods to assigning values to scripts:

% method 1: value is already stored in a variable in the command window


% method 2: values are already stored in the script file itself
% ex. script for calculating the area of a rectangle
L = 5
W = 3
% the values are already stored in the variables sa script file mismo

area_rektanggol = L * W

% method 3: input()
% this allows the user to enter values while the script is running

% sentence = input('ano fav number mo sa electric fan?: ')
% variable = input('message') <-- correct syntax

l = input('input length of rectangle: ')
w = input('input width of rectangle: ')

area = l * w; % add a semicolon to hide the output of the syntax


% part 2: outputs in script files

% there are 2 functions to output something:
% disp() and fprintf()

% disp() function
% - this function allows you to display values of variables or messages

disp(area)
% disp(variable) or disp('message') <-- correct syntax

% disp() doesn't let you combine variables and text into one formatted
% line, which is where fprintf() comes in

% fprintf() function

% fprintf('message %f' , variable name) <-- correct syntax
% %f acts as a placeholder for the variable

fprintf('the area of your rectangle is: %f' , area)

% expected output: the area of your rectangle is: 1035.000000

% notice how the function displays the value with 6 decimal places
% matlab displays values like that by default

% to control the number of decimal places, simply put ".(how many decimal
% places)" in between % and f

% ex. fprintf('the area of your rectangle is: %.2f' , area)

% displaying multiple variables:


fprintf('Length: %.2f, Width: %.2f, Area: %.2f\n' , l, w, area)

% matlab knows which variable goes to which placeholder because it reads
% the syntax from left to right.

% you may also use \n to create a new line

fprintf('Length: %.2f\n', l)
fprintf('Width: %.2f\n', w)
fprintf('Area: %.2f\n', area)

% practice demo 1: 

a = input('input side a: ');
b = input('input side b: ');
C = input('input angle C: ');

c = sqrt(a^2 + b^2 - 2*a*b * cosd(C));

disp(c)


% part 3: function files

% functions are special programs made for specific use cases

% structure of a function: function output = function_name(input)


% function Area_rect = PROGRAMMING_USING_EDITOR_WINDOW(l,w)

    %Area_rect = l * w

%end


% to call a function, type the following syntax in the command window:
% function_name(input,input)

% take note that the function name and .m file must be the same when
% calling a function from the command window.












