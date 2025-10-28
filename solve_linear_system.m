function solution = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   solution - 方程组的解向量

    % 检查矩阵维度是否匹配
    [m, n] = size(A);
    if length(b) ~= m
        error('系数矩阵A的行数必须与常数向量b的长度相等');
    end
    
    % 检查矩阵是否为方阵（对于唯一解的情况）
    if m ~= n
        warning('系数矩阵不是方阵，可能无解或有无穷多解');
    end
    
    % 检查矩阵的条件数，判断是否为病态矩阵
    cond_num = cond(A);
    if cond_num > 1e12
        warning('系数矩阵接近奇异，解可能不准确');
    end
    
    % 求解线性方程组
    solution = A \ b;
    
    % 验证解的正确性
    residual = norm(A * solution - b);
    if residual > 1e-10
        warning('解的精度较低，残差为: %e', residual);
    end
end