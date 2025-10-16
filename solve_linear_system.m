function solution = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM Solves a linear system of equations Ax = b
% 
% Inputs:
%   A - coefficient matrix (n x n)
%   b - right-hand side vector (n x 1)
%
% Output:
%   solution - the solution vector x (n x 1)

% Check if the inputs are valid
if size(A, 1) ~= size(A, 2)
    error('Matrix A must be square');
end

if size(A, 1) ~= length(b)
    error('Matrix A and vector b dimensions do not match');
end

% Solve the linear system Ax = b
solution = A \ b;  % Using MATLAB's backslash operator for efficiency

% Additional check for singular matrix
if rcond(A) < eps
    warning('Matrix is close to singular or badly scaled. Results may be inaccurate.');
end

end