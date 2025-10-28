function solution = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   solution - 方程组的解向量

    % 检查输入参数
    if nargin ~= 2
        error('需要两个输入参数: 系数矩阵A和常数向量b');
    end
    
    % 检查矩阵维度是否匹配
    [m, n] = size(A);
    if length(b) ~= m
        error('系数矩阵A的行数必须与常数向量b的长度相等');
    end
    
    % 检查矩阵是否为方阵（对于唯一解的情况）
    if m ~= n
        warning('系数矩阵不是方阵，可能无解或有无穷多解');
    end
    
    % 检查矩阵是否奇异（接近奇异）
    if rcond(A) < eps
        warning('系数矩阵接近奇异，解可能不准确');
        solution = A \ b;  % 使用最小二乘解
    else
        % 使用高斯消元法求解
        solution = A \ b;
    end
    
    % 验证解的正确性
    residual = norm(A * solution - b);
    if residual > 1e-10
        warning(['解的残差为: ', num2str(residual), '，解可能不准确']);
    end
end

% 示例用法
% A = [2, 1, 1; 1, 3, 2; 1, 0, 0];
% b = [2; 5; 1];
% x = solve_linear_system(A, b);
% disp(x);