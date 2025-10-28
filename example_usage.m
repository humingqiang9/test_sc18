% 示例：使用 solve_linear_system 函数求解线性方程组
% 方程组：
% 2x + 3y + z = 1
% 4x + 7y + 3z = 3
% 3x + 5y + 2z = 2

% 定义系数矩阵 A
A = [2, 3, 1;
     4, 7, 3;
     3, 5, 2];

% 定义常数向量 b
b = [1; 3; 2];

% 调用函数求解
fprintf('求解线性方程组：\n');
fprintf('2x + 3y + z = 1\n');
fprintf('4x + 7y + 3z = 3\n');
fprintf('3x + 5y + 2z = 2\n\n');

solution = solve_linear_system(A, b);

fprintf('解为：\n');
fprintf('x = %.4f\n', solution(1));
fprintf('y = %.4f\n', solution(2));
fprintf('z = %.4f\n', solution(3));

% 验证解
fprintf('\n验证：A * solution =\n');
result = A * solution;
disp(result);
fprintf('原始 b 向量 =\n');
disp(b);