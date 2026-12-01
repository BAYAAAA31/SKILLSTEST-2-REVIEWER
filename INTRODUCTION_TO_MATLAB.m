% module 5: introduction to MATLAB


% Part 1: Variables
% - matlab variables can be either scalar, a vector, or a matrix.
% - matlab variables are no longer needed to be declared.

% there are also rules for variable names:
% - variable names can only be up to 63 characters long.
% - may contain letters, digits, and underscores
% - variable names must start with a letter
% - avoid using names of built-in functions 
% - case sensitive (ex. matlab sees "x" and "X" as two separate variables).

% predefined matlab variables: 
% ans - results from an expression are saved here if it is not stored in a
% variable
% pi - used for pi dzuhh.
% i & j - used for representing the imaginary unit sqrt-1.
% NaN - stands for "not a number". used to represent indeterminate values.


% Part 2: operators

% + : addition
% - : subtraction
% * : multiplication
% / : scalar division
% ^ : exponentiation
% = : assignment operator
% .* : element-by-element multiplication for vectors and matrices.
% ./ : element-by-element division for vectors and matrices.
% .^ : element-by-element exponentiation for vectors and matrices.


% Part 3: built-in commands

% trigonometric functions:

% sin(x)
% cos(x)
% tan(x)
% cot(x)
% sec(x)
% csc(x)

% note that those are in radians, kung gusto mo degrees simply put "d" at
% the end (ex. sind(x) ). if inverse trig naman, just put a before every
% function (ex. asin(x) ). pag inverse trig in degrees just put d at the
% end (ex. asind(x) ).
% add h as a suffix for a hyperbolic function (not applicable if the trig function is in degrees.)

% others: 

% cart2sph() - cartesian to spherical coordinates
% cart2pol() - cartesian to polar
% sph2cart() - spherical to cartesian
% fix(x) - rounds towards to zero
% floor(x) - rounds towards a lower integer
% ceil(x) - rounds towards a higher integer
% round(x) - rounds towards the nearest integer
% primes(x) - all prime numbers less that x
% gcd(x) - greatest common factor
% lcm(x) - least common multiple
% rat(x) - rational approximation
% rats(x) - rational form
% rem(x) - remainder after division
% mod(x) - modulo
% sqrt(x) - square root 
% exp(x) - exponential function
% log(x) - logarithmic function
% abs(x) - magnitude of a complex variable
% angle(x) - angle of a complex number
% conj(x) - conjugate of a complex number
% real(x) - real part of a complex number
% imag(x) - imaginary part of a complex number


% demo 1:

% (mind every parenthesis, use spaces para di nakakalito)

(sin(30) + cos(25)) / tan(pi/6)  + (456^(1/3) + 323^(1/3) ) / cosh(5)

% output should be 0.2017


% Part 4: Arrays


% Defining Arrays:

x = [1 2 3] % correct syntax for defining an array

y = [1,
     2, 
     3] % sytnax for columns

% combining the two, we can make matrices

A = [1 2 3,
     4 5 6,
     7 8 9]

% we can also use sequencing to make arrays with more numbers

B = [0 : 2 : 10] 
% variable name = [start value, increment, stop value]

C = [0 : 2 : 20,
     0 : 1 : 10,
     0 : 3 : 30]

% to make column vectors, you can add the transpose operator " .' "
% .' - transpose operator

v = [0 : 2: 10].' % outputs a column vector


% Array indexing:

a = [3 4 2 1 9,
    0 6 4 3 8 ,
    0 8 9 5 7 ,
    6 0 6 1 6,
    9 5 8 7 2]

% the correct syntax for calling a specific position in an array is
% variable name(row , column)
% matlab uses one-based indexing, meaning the index number starts at 1,
% unlike c++ na 0 and starting index number.

a(5,4) % calls a single element in the matrix

% you can also call multiple elements by adding square brackets

a(3 , [2,3]) % calls the elements from 2nd and 3rd column of the 3rd row.

% you can call specific rows and columns as well

a(1:2 , 1:5) % calls the whole 1st and 2nd row of 1st to 5th columns


% Transpose Operator:
% transposing a matrix swaps its rows and and columns, there are three ways
% to do this and each of them have different use cases.

transpose(a)
a'
a.'

% these 3 outputs the same thing on real numbers, if we try to do the same
% on complex numbers

b = [3+2j  -6-7j   1-j
    -5+2j   3+j    1+7j
    4-3j   7+8j   3j]

transpose(b) % swaps the rows and columns and changes the sign of each imaginary component of the complex number
b' % also does the same

b.' % this performs a non-conjugate transpose, it swaps the rows and columns but doesn't change its signs

% arithmetic operations of scalar values on vectors

a + 3 % adding a scalar value to a vector performs the operation on each vector in a matrix

a * 3

% Part 5: more matlab commands

% eye(n) - creates an nth order identity matrix
% ones(1) - creates an m x n matrix where all elements have the value of 1
% rand (m , n) - creates a matrix with its elements uniformly distributed
% from 0 to 1

% randn(m,n) - same with rand but with gaussian distributed elements of
% zero mean  and unit variance
% magic(n) - creates a matrix where the sum of its diagonal rows and
% columns are equal

% size(a) - returns the dimensions of the matrix
% length(a) - returns either the number of elements in a matrix or its
% dimensions

% sum (a) - returns the sum of elements in a matrix
% sort(a) - sorts each column in a matrix in an ascending order
% det(a) - returns the determinant of a matrix
% inv(a) - returns the inverse of a matrix
% rank(a) - returns the rank of the matrix
% eig(a) - returns the eigenvalues of a matrix
% norm(a) - returns the norm of a vector or matrix