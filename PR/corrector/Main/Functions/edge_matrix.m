function [M] = edge_matrix(edge, marker, ele, node, center)

    m = size(edge, 1);
    r = size(ele, 1);
    M = zeros(m, 17);

    M(:,1:2) = edge;  % Store edge node indices

    for i = 1:r
        tri = ele(i, :);           % Triangle vertices
        triCenter = center(i, :); % Center of current triangle
        edgeIndices = find_edge(edge, tri);  % Indices of edges in this triangle

        for j = 1:length(edgeIndices)
            eIdx = edgeIndices(j);
            a = edge(eIdx, 1);
            b = edge(eIdx, 2);
            A = node(a, :);  % Endpoint A
            B = node(b, :);  % Endpoint B

            dx = B(1) - A(1);
            dy = B(2) - A(2);

            % Find the other triangle sharing this edge
            otherTri = otherTriNum(i, a, b, ele);
            hasOther = otherTri ~= 0;
            if hasOther
                otherCenter = center(otherTri, :);
                I = intersection(A, B, triCenter, otherCenter);
            end

            % Determine which triangle is on the left (K) or right (L)
            if isK(triCenter, A, B, dx, dy) || marker(eIdx)
                M(eIdx, 3) = i;  % Triangle is on the left
                M(eIdx,9) = triangle_area(triCenter,I,A);
                M(eIdx,10) = triangle_area(triCenter,I,B);                
                if hasOther
                    M(eIdx, 6) = norm(triCenter - I, 2);
                else
                    P = orth_proj(triCenter, A, B);
                    M(eIdx, 6) = norm(triCenter - P, 2);
                end
            else
                M(eIdx, 4) = i;  % Triangle is on the right
                M(eIdx,11) = triangle_area(triCenter,I,A);
                M(eIdx,12) = triangle_area(triCenter,I,B);
                if hasOther
                    M(eIdx, 7) = norm(triCenter - I, 2);
                else
                    P = orth_proj(triCenter, A, B);
                    M(eIdx, 7) = norm(triCenter - P, 2);
                end
            end
         
            % Store edge length only once
            if M(eIdx, 5) == 0
                M(eIdx, 5) = hypot(dx, dy);  % sqrt(dx^2 + dy^2)
            end
            % Store composant of normal of K->L
            if hasOther
                P_2 = orth_proj(A, triCenter, otherCenter);
                P_2A = (P_2-A)/norm((P_2-A),2);
                M(eIdx, 13) = P_2A(1);
                M(eIdx, 14) = P_2A(2);
            else
                P_2 = orth_proj(A, triCenter, P);
                P_2A = (P_2-A)/norm((P_2-A),2);
                M(eIdx, 13) = P_2A(1);
                M(eIdx, 14) = P_2A(2);
            end
            % Store Composant of normal of edge
                P_2 = orth_proj(triCenter,A,B);
                P_2C = -(P_2-triCenter)/norm((P_2-triCenter),2);
                M(eIdx, 15) = P_2C(1);
                M(eIdx, 16) = P_2C(2);
        end
    end
    M(:,8) = M(:,7)+M(:,6);
    M(:,17) = marker;
end
