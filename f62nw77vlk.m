function x = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   x - 方程组的解

    % 检查矩阵维度是否匹配
    [m, n] = size(A);
    if m ~= length(b)
        error('系数矩阵A的行数必须与常数向量b的长度相同');
    end
    
    % 检查矩阵是否为方阵（对于唯一解）
    if m ~= n
        warning('系数矩阵不是方阵，可能无解或有无穷多解');
    end
    
    % 检查矩阵的行列式（对于方阵）
    if m == n
        detA = det(A);
        if abs(detA) < eps
            warning('系数矩阵接近奇异，可能无唯一解');
        end
    end
    
    % 使用MATLAB内置函数求解线性方程组
    % 使用左除运算符 \ 是求解线性方程组的推荐方法
    x = A \ b;
    
    % 验证解的正确性
    residual = norm(A * x - b);
    if residual > 1e-10
        warning('解的残差较大，可能不准确，残差值为: %f', residual);
    end
    
    fprintf('线性方程组求解完成\n');
    fprintf('解向量 x = \n');
    disp(x);
    fprintf('验证: Ax = \n');
    disp(A*x);
    fprintf('b = \n');
    disp(b);
    fprintf('残差 (norm(A*x-b)): %e\n', residual);
end