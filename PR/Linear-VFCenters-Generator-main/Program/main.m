format long e;  % Set format to long e for all numerical output
addpath('Functions');
addpath('../Routines')   

fprintf('Loading mesh data...\n');
m = mesh_reader();
fprintf('   Mesh loaded: %d elements, %d edges, %d nodes\n', m.nb_ele, m.nb_edge, m.nb_node);

fprintf('Constructing matrices...\n');
A = orth_matrix(m);
fprintf('   Orthogonality matrix: %d x %d\n', size(A,1), size(A,2));

[B,b] = mem_matrix(m);
fprintf('   Membership matrix: %d x %d\n', size(B,1), size(B,2));

fprintf('Setting up optimization problem...\n');
% resolution de systeme 
y = [m.centre(:,1);m.centre(:,2)];

n = length(y);
f = [zeros(n,1); ones(n,1)];  % minimiser la somme des t_i

% Contraintes pour ||x - y||_1
I = eye(n);
A1 = [ I, -I ];   % x - y - t <= 0  → x - t <= y
A2 = [-I, -I ];   % -x + y - t <= 0 → -x - t <= -y
A_abs = [A1; A2];
b_abs = [y; -y];

% Ajouter vos contraintes initiales Bx ≤ b
eps = 1e-10;
Aineq = [A_abs; B, zeros(size(B,1), n)];
bineq = [b_abs; b - eps];

% Contraintes d'égalité Ax = beq → étendre à x,t
Aeq = [A, zeros(size(A,1), n)];
beq = zeros(size(A,1), 1);

fprintf('   Problem size: %d inequality constraints, %d equality constraints\n', size(Aineq,1), size(Aeq,1));
fprintf('   Variables: %d (including slack variables)\n', length(f));

fprintf('Solving linear programming problem...\n');
% Résolution
z = linprog_python(f, Aineq, bineq, Aeq, beq);

if ~isempty(z)
    x = z(1:n)';
    C = [x(1:n/2) x(n/2+1:n)];
    
    fprintf('Optimization completed successfully!\n');
    fprintf('   Solution found with %d variables\n', length(x));
    
    % Display original vs optimized centers
    %fprintf('Original centers:\n');
    %disp(m.centre);
    %fprintf('Optimized centers:\n');
    %disp(C);
    
    fprintf('Generating visualizations...\n');
    m.centre = C;
    mesh_drawer(m, 0);
    
    fprintf('Saving results...\n');
    %% Generate Center File
    % Vider le dossier Mesh avant d'écrire New_Center.center
    meshDir = fullfile("..", "Mesh");

    if isfolder(meshDir)
    delete(fullfile(meshDir, '*'));  % supprime tous les fichiers du dossier
    end


    center_path = fullfile("../Mesh", sprintf('New_Center.center'));
    fid = fopen(center_path, 'w');
    assert(fid ~= -1, 'Failed to open center file');
    fprintf(fid, 'Centers:\n');
    fprintf(fid, matrix2str(C));
    fclose(fid);

    fprintf('   Results saved to %s\n', center_path);
    fprintf('Optimization complete!\n');
else
    fprintf('Optimization failed!\n');
    fprintf('   No feasible solution found\n');
end
