function [x, info] = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   x - 解向量
%   info - 求解信息结构体，包含:
%          status: 'success', 'singular', 'inconsistent'
%          message: 详细信息

    % 初始化信息结构体
    info.status = 'success';
    info.message = 'Solution found successfully';
    
    % 检查输入维度是否匹配
    [m, n] = size(A);
    if length(b) ~= m
        error('系数矩阵A的行数必须与向量b的长度相等');
    end
    
    % 检查矩阵是否为方阵（对于唯一解）
    if m == n
        % 检查矩阵的行列式
        detA = det(A);
        if abs(detA) < eps
            % 矩阵奇异，可能无解或有无穷多解
            rA = rank(A);
            Ab = [A, b];
            rAb = rank(Ab);
            
            if rA == rAb
                info.status = 'inconsistent';
                info.message = 'Matrix is singular but system is consistent - infinite solutions exist';
                % 使用伪逆求一个解
                x = pinv(A) * b;
            else
                info.status = 'singular';
                info.message = 'Matrix is singular and system is inconsistent - no solution exists';
                x = [];
            end
        else
            % 使用左除求解（MATLAB推荐方法）
            x = A \ b;
        end
    elseif m > n
        % 超定系统（方程数多于未知数），求最小二乘解
        info.message = 'Overdetermined system - least squares solution computed';
        x = A \ b;  % MATLAB会自动使用最小二乘法
    else
        % 欠定系统（方程数少于未知数），求最小范数解
        info.message = 'Underdetermined system - minimum norm solution computed';
        x = A \ b;  % MATLAB会自动使用最小范数解
    end
end

% 示例用法函数
function example_usage()
    fprintf('=== 线性方程组求解示例 ===\n');
    
    % 示例1: 普通方程组
    fprintf('\n示例1: 普通方程组\n');
    A1 = [2, 1; 1, -1];
    b1 = [5; 1];
    [x1, info1] = solve_linear_system(A1, b1);
    fprintf('A = \n'); disp(A1);
    fprintf('b = \n'); disp(b1);
    fprintf('解 x = \n'); disp(x1);
    fprintf('信息: %s\n', info1.message);
    
    % 示例2: 三阶方程组
    fprintf('\n示例2: 三阶方程组\n');
    A2 = [1, 2, 3; 4, 5, 6; 7, 8, 10];
    b2 = [1; 2; 3];
    [x2, info2] = solve_linear_system(A2, b2);
    fprintf('A = \n'); disp(A2);
    fprintf('b = \n'); disp(b2);
    fprintf('解 x = \n'); disp(x2);
    fprintf('信息: %s\n', info2.message);
    
    % 示例3: 奇异矩阵
    fprintf('\n示例3: 奇异矩阵\n');
    A3 = [1, 2; 2, 4];
    b3 = [3; 6];
    [x3, info3] = solve_linear_system(A3, b3);
    fprintf('A = \n'); disp(A3);
    fprintf('b = \n'); disp(b3);
    fprintf('解 x = \n'); disp(x3);
    fprintf('信息: %s\n', info3.message);
end