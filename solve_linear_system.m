function [x, info] = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   x - 方程组的解
%   info - 解的信息结构体，包含解的状态和条件数

    % 检查输入参数
    if nargin < 2
        error('需要提供系数矩阵A和常数向量b');
    end
    
    % 检查矩阵维度是否匹配
    [m, n] = size(A);
    if m ~= length(b)
        error('矩阵A的行数必须与向量b的长度相同');
    end
    
    % 初始化信息结构体
    info = struct();
    
    % 计算矩阵的条件数，评估解的稳定性
    info.condition_number = cond(A);
    
    % 检查矩阵是否接近奇异
    if info.condition_number > 1e12
        warning('矩阵接近奇异，解可能不稳定');
        info.is_well_conditioned = false;
    else
        info.is_well_conditioned = true;
    end
    
    % 尝试求解线性方程组
    try
        % 首先尝试使用左除法求解（MATLAB推荐的方法）
        x = A \ b;
        
        % 验证解的准确性
        residual = norm(A * x - b);
        info.residual = residual;
        
        % 如果残差过大，可能存在问题
        if residual > 1e-10
            info.solution_status = '可能不准确';
        else
            info.solution_status = '准确';
        end
        
    catch ME
        % 如果直接求解失败，尝试使用伪逆
        if strcmp(ME.identifier, 'MATLAB:MatrixSingular')
            x = pinv(A) * b;  % 使用伪逆求解
            info.solution_status = '使用伪逆求解';
        else
            rethrow(ME);
        end
    end
    
    % 如果是超定或欠定系统，提供更多信息
    if m > n
        info.system_type = '超定系统（方程数 > 未知数个数）';
    elseif m < n
        info.system_type = '欠定系统（方程数 < 未知数个数）';
    else
        info.system_type = '方阵系统';
    end
end

% 示例用法:
% A = [2 1; 1 -1];
% b = [3; 0];
% [x, info] = solve_linear_system(A, b);
% disp(x);