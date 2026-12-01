% PROBLEM C VECTOR: MULTIPLES-OF-THREE ISOLATION
% Name: PUNONGBAYAN AJ ANDRIZ J.
% Section: 2ECE-A

function [multiple3, notmultiple3] = split3_vector(x)

% Logical index mask for values divisible by 3 (including 0)
is_mult3 = (mod(x, 3) == 0);

% Extract elements while preserving vector order
multiple3 = x(is_mult3);
notmultiple3 = x(~is_mult3);
end