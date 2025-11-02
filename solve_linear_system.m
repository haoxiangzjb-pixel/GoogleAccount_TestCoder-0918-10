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

    % 检查输入矩阵的维度是否匹配
    [m, n] = size(A);
    if length(b) ~= m
        error('系数矩阵A的行数必须与常数向量b的长度相等');
    end
    
    % 检查矩阵是否为方阵
    if m ~= n
        warning('系数矩阵不是方阵，使用最小二乘解');
        x = A \ b;  % 使用最小二乘法求解
    else
        % 检查矩阵的行列式是否接近零（判断是否奇异）
        detA = det(A);
        if abs(detA) < 1e-10
            warning('系数矩阵接近奇异，解可能不稳定');
        end
        
        % 使用左除运算符求解线性方程组
        x = A \ b;
    end
    
    % 验证解的正确性
    residual = A * x - b;
    if norm(residual) > 1e-10
        warning('解的残差较大，可能不准确');
    end
end