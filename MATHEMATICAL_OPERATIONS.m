% module 5: mathematical operations

% part 1: polynomials

% polynomial - A polynomial is an expression consisting of terms involving variables raised to powers
% multiplied by coefficients.

% matlab represents polynomials as vectors containing its coefficients

%[p(x)=3x^4-2x^3+5x^2+7x-9] is represented as

p = [3 2 5 7 -9]

% in polynomials where there are missing powers,
% such as f(x)=4x^4+2x^2-7, you just add zero

f = [4 0 2 0 7]

% part 2: polynomial operations

%{
Command                         | Purpose
--------------------------------|-------------------------------------------------------------------------
polyval(p,x)                    | Evaluates a polynomial at a given value of x
conv(u,v)                       | Multiplies two polynomials
deconv(u,v)                     | Divides two polynomials
roots(p)                        | Finds the roots of a polynomial
residue(b,a)                    | Performs partial fraction decomposition
polyder(p)                      | Differentiates a polynomial
polyder(u,v)                    | Differentiates the product of two polynomials
polyder(u,v) with two outputs   | Gives numerator and denominator coefficients for the derivative of a quotient
polyfit(x,y,n)                  | Fits a polynomial of degree n to data points
%}

% Shared Variables for All Commands
p = [1 -5 6];        % Polynomial: x^2 - 5x + 6
u = [1 2];           % Polynomial: x + 2
v = [1 -3];          % Polynomial: x - 3
b = [3 7];           % Numerator polynomial: 3x + 7
a = [1 -5 6];        % Denominator polynomial: x^2 - 5x + 6
x = [0 1 2 3 4];     % Independent variable vector
y = [6 2 0 0 2];     % Dependent variable vector (points on x^2 - 5x + 6)
n = 2;               % Degree of polynomial fit

% 1. polyval(p,x) - Evaluates polynomial p at values in x
val = polyval(p, x)

% 2. conv(u,v) - Multiplies polynomials u and v
prod_uv = conv(u, v)

% 3. deconv(u,v) - Divides polynomial u by v (returns quotient q and remainder r)
[q, r] = deconv(u, v)

% 4. roots(p) - Finds the roots of polynomial p
rts = roots(p)

% 5. residue(b,a) - Partial fraction decomposition of b(s)/a(s)
[res, poles, direct] = residue(b, a)

% 6. polyder(p) - Differentiates polynomial p
dp = polyder(p)

% 7. polyder(u,v) - Differentiates the product of u and v
d_prod = polyder(u, v)

% 8. [num, den] = polyder(u,v) - Differentiates the quotient u/v
[num, den] = polyder(u, v)

% 9. polyfit(x,y,n) - Fits a polynomial of degree n to data (x, y)
p_fit = polyfit(x, y, n)

%{


part 3. SYMBOLIC SETUP
---------------------------------------------------------------------------
syms x y z                | Declares symbolic variables for calculus/limits

part 4. LIMITS
---------------------------------------------------------------------------
limit(f,x) or limit(f)    | Limit of f(x) as x -> 0
limit(f,x,a) or limit(f,a)| Limit of f(x) as x -> a
limit(f,x,a,'left')       | Left-hand limit of f(x) as x -> a-
limit(f,x,a,'right')      | Right-hand limit of f(x) as x -> a+

part 5. DIFFERENTIATION
---------------------------------------------------------------------------
diff(f,x) or diff(f)      | First derivative of f(x) with respect to x
diff(f,x,n) or diff(f,n)  | nth derivative of f(x) with respect to x
diff(f,y)                 | Partial derivative of f(x,y) with respect to y
diff(f,y,n)               | nth partial derivative of f(x,y) with respect to y

part 6. INTEGRATION
---------------------------------------------------------------------------
int(f,x) or int(f)        | Indefinite integral of f(x) with respect to x
int(f,y)                  | Indefinite integral of f(x,y) with respect to y
int(f,x,a,b) or int(f,a,b)| Definite integral of f(x) from a to b
int(f,y,a,b)              | Definite integral of f(x,y) wrt y from a to b

part 7. VECTOR CALCULUS
---------------------------------------------------------------------------
gradient(V)               | Gradient of scalar field V (del V)
divergence(D)             | Divergence of vector field D (del . D)
curl(E)                   | Curl of vector field E (del x E)
laplacian(V)              | Laplacian of scalar field V (del^2 V)
%}


% sample codes

% 1. SYMBOLIC SETUP
% Declares symbolic variables and functions for limits, calculus, and vector calculus
syms x y z
f1 = sin(x)/x;                  % Single-variable function for limits
f2 = x^3 * y^2 + 4*x*y;         % Multi-variable function for differentiation & integration
V  = x^2*y + y^2*z;             % Scalar field for gradient & laplacian
D  = [x^2, y^3, z^4];           % 3D vector field for divergence
E  = [y*z, x*z, x*y];           % 3D vector field for curl

% 2. LIMITS
limit(f1, x)                    % Limit of f1 as x -> 0 (same as limit(f1))
limit(f1, x, pi/2)              % Limit of f1 as x -> pi/2 (same as limit(f1, pi/2))
limit(1/x, x, 0, 'left')        % Left-hand limit as x -> 0- (-Inf)
limit(1/x, x, 0, 'right')       % Right-hand limit as x -> 0+ (Inf)

% 3. DIFFERENTIATION
diff(f2, x)                     % First derivative of f2 with respect to x
diff(f2, x, 2)                  % Second derivative of f2 with respect to x
diff(f2, y)                     % Partial derivative of f2 with respect to y
diff(f2, y, 2)                  % Second partial derivative of f2 with respect to y

% 4. INTEGRATION
int(f2, x)                      % Indefinite integral of f2 with respect to x
int(f2, y)                      % Indefinite integral of f2 with respect to y
int(f2, x, 0, 2)                % Definite integral of f2 wrt x from 0 to 2
int(f2, y, 1, 3)                % Definite integral of f2 wrt y from 1 to 3

% 5. VECTOR CALCULUS
gradient(V, [x, y, z])          % Gradient of scalar field V (del V)
divergence(D, [x, y, z])        % Divergence of vector field D (del . D)
curl(E, [x, y, z])              % Curl of vector field E (del x E)
laplacian(V, [x, y, z])         % Laplacian of scalar field V (del^2 V)


