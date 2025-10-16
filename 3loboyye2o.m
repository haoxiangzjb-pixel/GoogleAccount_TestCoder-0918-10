function [x, info] = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
%
% 输入:
%   A - 系数矩阵 (n x n)
%   b - 常数向量 (n x 1)
%
% 输出:
%   x - 解向量
%   info - 求解信息结构体
%     .success - 求解是否成功
%     .message - 求解信息
%     .condition_number - 矩阵条件数
%
% 示例:
%   A = [2, 1; 1, -1];
%   b = [3; 0];
%   [x, info] = solve_linear_system(A, b);
%   disp(x);

    info.success = true;
    info.message = '求解成功';
    
    % 检查输入矩阵维度
    [m, n] = size(A);
    if m ~= n
        error('系数矩阵A必须是方阵');
    end
    
    if length(b) ~= n
        error('常数向量b的长度必须与矩阵A的行数相同');
    end
    
    % 计算矩阵条件数
    info.condition_number = cond(A);
    
    % 检查矩阵是否接近奇异
    if info.condition_number > 1e12
        info.success = false;
        info.message = '警告: 矩阵接近奇异，解可能不准确';
    end
    
    % 求解线性方程组
    if info.success
        try
            x = A \ b;  % 使用MATLAB的左除运算符求解
        catch ME
            info.success = false;
            info.message = ['求解失败: ', ME.message];
            x = [];
        end
    else
        % 如果矩阵接近奇异，尝试使用伪逆
        x = pinv(A) * b;
        info.message = [info.message, ', 使用伪逆求解'];
    end
    
    % 验证解的正确性
    if ~isempty(x)
        residual = norm(A*x - b);
        info.residual = residual;
        if residual > 1e-10
            info.message = [info.message, ', 解的残差较大'];
        end
    end
end