

function cq = classifyquadratic(a,b,c)
% function output = function_name(input, input, input)
if a == 0

    disp('invalid!!')

end % an if statement where if a is zero the expression inside the statement prompts

% if the statement isnt satisfied it moves to the rest of the code

cq = b^2 - 4 * a * c % expression for calculating the discrimiant

if cq > 0
    disp('two distinct real roots')
elseif cq == 0
    disp('one repeated real root')
elseif cq < 0
    disp('two complex roots')
end


end 


