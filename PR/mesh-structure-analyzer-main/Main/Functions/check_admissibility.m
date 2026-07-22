function check_admissibility(edge, node, centers)
    tol = 1e-10;
    for i = 1:size(edge,1)
        t1 = edge(i,3);
        t2 = edge(i,4);
        if t2 > 0  % Arête intérieure
            % Coordonnées extrémités
            P1 = node(edge(i,1), :);
            P2 = node(edge(i,2), :);
            E = P2 - P1;

            % Centres des deux triangles
            C1 = centers(t1,:);
            C2 = centers(t2,:);
            D = C2 - C1;

            % Test orthogonalité
            if abs(dot(E, D)) > tol
                fprintf("Arête %d NON perpendiculaire : dot = %.2e\n", i, dot(E, D));
            end
        end
    end
end
