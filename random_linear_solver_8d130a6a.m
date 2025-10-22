function x = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   x - 方程组的解向量
%
% 示例:
%   A = [2, 1; 1, -1];
%   b = [3; 0];
%   x = solve_linear_system(A, b);

    % 检查矩阵维度是否匹配
    [m, n] = size(A);
    if length(b) ~= m
        error('矩阵A的行数必须与向量b的长度相同');
    end
    
    % 检查矩阵是否为方阵
    if m ~= n
        warning('矩阵A不是方阵，使用最小二乘法求解');
        x = A \ b;  % 使用最小二乘法
    else
        % 检查矩阵是否奇异
        if rcond(A) < eps
            warning('矩阵A接近奇异，解可能不准确');
            x = A \ b;
        else
            % 使用高斯消元法求解
            x = A \ b;
        end
    end
end

% 示例用法
function demo()
    fprintf('线性方程组求解示例:\n');
    
    % 示例1: 2x + y = 3, x - y = 0
    % 即: [2, 1; 1, -1] * [x; y] = [3; 0]
    A1 = [2, 1; 1, -1];
    b1 = [3; 0];
    x1 = solve_linear_system(A1, b1);
    fprintf('示例1:\n');
    fprintf('A = \n');
    fprintf('  [%d, %d;\n', A1(1,1), A1(1,2));
    fprintf('   %d, %d]\n', A1(2,1), A1(2,2));
    fprintf('b = [%d; %d]\n', b1(1), b1(2));
    fprintf('解: x = [%g; %g]\n', x1(1), x1(2));
    fprintf('验证: A*x = [%g; %g]\n\n', A1*x1(1,1), A1*x1(2,1));
    
    % 示例2: 三元线性方程组
    % 2x + y + z = 8
    % x + 3y + 2z = 13
    % 3x + 2y + z = 10
    A2 = [2, 1, 1; 1, 3, 2; 3, 2, 1];
    b2 = [8; 13; 10];
    x2 = solve_linear_system(A2, b2);
    fprintf('示例2:\n');
    fprintf('A = \n');
    for i = 1:3
        fprintf('  [%d, %d, %d]\n', A2(i,1), A2(i,2), A2(i,3));
    end
    fprintf('b = [%d; %d; %d]\n', b2(1), b2(2), b2(3));
    fprintf('解: x = [%g; %g; %g]\n', x2(1), x2(2), x2(3));
    fprintf('验证: A*x ≈ b? [%g; %g; %g] ≈ [%g; %g; %g]\n', ...
        A2*x2(1), A2*x2(2), A2*x2(3), b2(1), b2(2), b2(3));
end

% 运行示例
demo();