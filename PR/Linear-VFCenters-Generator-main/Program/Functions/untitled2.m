f = [1;1];
A_ub = [];
b_ub = [];
A_eq = [1 1];
b_eq = 3;

x = linprog_python(f, A_ub, b_ub, A_eq, b_eq);
disp('Solution x =');
disp(x);