function [M] = center_generator(ele, node)
    format long e
% % CENTER_GENERATOR - Calcule les centres des cercles circonscrits de chaque triangle
% %
% % Entrées :
% %   ele  - (m x 3) matrice des triangles (indices des nœuds)
% %   node - (n x 2) matrice des coordonnées des nœuds
% %
% % Sortie :
% %   M - (m x 2) matrice des coordonnées des centres des cercles circonscrits
% m = size(ele, 1); % Nombre de triangles
% M = zeros(m, 2);  % Initialisation des centres
% 
% % Tolerance for checking degenerate triangles (collinear points)
% tol = 1e-12; % A small value for floating-point comparison
% 
% for i = 1:m
%     % Extraire les coordonnées des trois sommets du triangle
%     A = node(ele(i,1), :);
%     B = node(ele(i,2), :);
%     C = node(ele(i,3), :);
% 
%     % Vecteurs AB et AC
%     AB = B - A;
%     AC = C - A;
% 
%     % Matrix of the linear system (M_sys from derivation)
%     M_sys = 2 * [AB; AC];
% 
%     % Right-hand side of the linear system (rhs_sys from derivation)
%     rhs_sys = [norm(B)^2 - norm(A)^2; norm(C)^2 - norm(A)^2];
% 
%     % Check for degenerate triangles (M_sys becomes singular if A, B, C are collinear)
%     % The determinant of M_sys is 2 * (AB_x * AC_y - AB_y * AC_x) = 2 * det([AB; AC])
%     % This is proportional to the signed area of the triangle formed by A, B, C.
%     if abs(det(M_sys)) < tol
%         % Triangle is degenerate (vertices are collinear).
%         % A circumcenter doesn't exist in the finite plane.
%         % Fallback to centroid (center of gravity) as a robust alternative.
%         M(i,:) = (A + B + C) / 3;
%     else
%         % Solve for the circumcenter O
%         % O is a column vector [x; y]
%         O = M_sys \ rhs_sys; % CORRECT: No transpose of M_sys and no A' addition
% 
%         % Store in M (transpose O to get a row vector)
%         M(i,:) = O';
%     end
% end
    m = size(ele, 1);
    M = zeros(m, 2);
    for i = 1:m
        A = node(ele(i,1), :);
        B = node(ele(i,2), :);
        C = node(ele(i,3), :);
        AB = B - A;
        AC = C - A;
        M_lin = 2 * [AB; AC];
        rhs = [norm(B)^2 - norm(A)^2; norm(C)^2 - norm(A)^2];
        % Vérifier si le triangle est dégénéré
        if abs(det(M_lin)) < 1e-10
            warning('Triangle %d est dégénéré.', i);
            M(i,:) = [NaN, NaN];
            continue;
        end
        O = A' + M_lin \ rhs;
        M(i,:) = O';
        % Vérifier si le centre est à l'intérieur
        if ~is_point_inside_triangle(A, B, C, O')
            warning('Triangle %d : le circoncentre est à l''extérieur.', i);
        end
    end
end

function inside = is_point_inside_triangle(A, B, C, O)
    % Vérifie si le point O est à l'intérieur du triangle ABC
    % Calcule les produits vectoriels (en 2D, c'est le déterminant)
    cross1 = (B(1)-A(1))*(O(2)-A(2)) - (B(2)-A(2))*(O(1)-A(1));
    cross2 = (C(1)-B(1))*(O(2)-B(2)) - (C(2)-B(2))*(O(1)-B(1));
    cross3 = (A(1)-C(1))*(O(2)-C(2)) - (A(2)-C(2))*(O(1)-C(1));
    % Vérifie si tous les produits ont le même signe
    inside = (cross1 > 0 && cross2 > 0 && cross3 > 0) || (cross1 < 0 && cross2 < 0 && cross3 < 0);
end