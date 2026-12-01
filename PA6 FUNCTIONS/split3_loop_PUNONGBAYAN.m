% PROBLEM C LOOP: MULTIPLES-OF-THREE ISOLATION
% Name: PUNONGBAYAN, AJ ANDRIZ J.

% Section: 2ECE-A

x = [12 -7 9 4 0 15 8 -3 10];

function [multiple3, notmultiple3] = split3_loop(x)

multiple3 = [];
notmultiple3 = [];

for i = 1:length(x) % range of the loop, starts at the 1st element and ends at the last element depending on the length of the vector
    val = x(i);    
    if mod(val, 3) == 0
        multiple3(end+1) = val; 
    else
        notmultiple3(end+1) = val; 
    end
end
end

[multiple3, notmultiple3] = split3_loop(x)

% function splits the vector into 2, one with all the integers divisible by
% 3 and one with all the integers that aren't