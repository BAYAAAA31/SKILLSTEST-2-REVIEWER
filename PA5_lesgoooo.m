
%Part A

R = [5 -2 0 7,
     1 3 -4 2,
     6 0 8 -1]
% produces a 4x4 matrix

Z = [2+3i -1+4i 5-2i,
     -3+i 6 2+5i]
% produces a 2x3 matrix of complex numbers

% transposing matrix R:

transpose(R)
R'
% these two transposes complex numbers and flips their signs

R.' % used for transposing complex numbers without changing each element's sign

% transposing matrix Z:

transpose(Z)
Z'
Z.' 

%Part B

a = [2 -1 3 2,
     1 4 -2 1,
     3 2 1 -1
     -2 3 4 2]

b = [16,
     -7,
     6,
     7]

x_inv = inv(a) * b % syntax multiplies b, a vertical vector to every element in 'a' in a 4x1 range.


x_cramer = arrayfun ( @(i) det([a(: , 1:i-1), b , a(: , i+1:end)]) / det(a), 1:4 )'

% arrayfun - a loop that applies a function to every element in an array
% @(i) - defines the function, similar to f(x).

% det([a(: , 1:i-1), b , a(: , i+1:end)]) - uses slicing to put
% vector b in a column "i" in matrix A, which gives you your new
% determinant

% / det(a) - divides your new determinant with the original determinant

% 1:4 - stops the loop after 4 columns


det_a = det(a)

norm_diff = norm(x_inv - x_cramer)

norm_residual = norm(a * x_inv - b)



