function [M] = edge_matrix2(edge, marker, ele, node, center)
    format long e
    KK = [];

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
            % otherTri = otherTriNum(i, a, b, ele);
            % hasOther = otherTri ~= 0;
            % if ~hasOther
            if marker(eIdx) == 1
                % disp("HELLO")
                % i
                % eIdx
                 M(eIdx, 3) = i;  % Triangle is on the left
                 M(eIdx, 4) = -1;  % Triangle is on the left
                 % XK -> Edge
                 P = orth_proj(triCenter, A, B);
                 M(eIdx, 6) = norm(triCenter - P, 2);
                 % Mes XK deb
                 M(eIdx,9) = triangle_area(triCenter,P,A);
                 M(eIdx,10) = triangle_area(triCenter,P,B);
                 % Store composant of normal of K->L
                 % P_2 = orth_proj(A, triCenter, P);
                 % P_2A = (P_2-A)/norm((P_2-A),2);
                 P_2A = (B-A)/norm((B-A),2);
                 M(eIdx, 15) = P_2A(1);
                 M(eIdx, 16) = P_2A(2);

                % Store Composant of normal of edge
                P_2 = orth_proj(triCenter,A,B);
                P_2C = (P_2-triCenter)/norm((P_2-triCenter),2);
                M(eIdx, 13) = P_2C(1);
                M(eIdx, 14) = P_2C(2);        
            else
                % disp("hi")
                otherTri = otherTriNum(i, a, b, ele);
                otherCenter = center(otherTri, :);
                I = intersection(A, B, triCenter, otherCenter);
                % KK = [KK; eIdx i otherTri isK(triCenter, A, B, dx, dy)];
                 %if isK(triCenter, A, B, dx, dy)
                 if isK(eIdx, triCenter, edge, node)
                    if M(eIdx, 3) == 0 && M(eIdx,4) == 0
                         M(eIdx, 3) = i;  % Triangle is on the left
                         M(eIdx, 4) = otherTri;  % Triangle is on the left
                    else
                        if M(eIdx, 3) ~= i || M(eIdx, 4) ~= otherTri
                             % M(eIdx, 3)
                             % 
                             % M(eIdx, 4) 
                             % i
                             % otherTri
                            disp('contraduction dans la position des K et L')
                        end
                    end
                    M(eIdx, 6) = norm(triCenter - I, 2);
                    M(eIdx, 7) = norm(otherCenter - I, 2);
                    % M(eIdx, 8) = norm(triCenter - otherCenter , 2);
                    M(eIdx,9) = triangle_area(triCenter,I,A);
                    M(eIdx,10) = triangle_area(triCenter,I,B); 
                    M(eIdx,11) = triangle_area(otherCenter,I,A);
                    M(eIdx,12) = triangle_area(otherCenter,I,B); 
                    % Store composant of normal of K->L
                    % P_2 = orth_proj(A, triCenter, otherCenter);
                    % P_2A = (P_2-A)/norm((P_2-A),2);
                    P_2A = (B-A)/norm((B-A),2);
                    M(eIdx, 15) = P_2A(1);
                    M(eIdx, 16) = P_2A(2); 
                % Store Composant of normal of edge
                P_2 = orth_proj(triCenter,A,B);
                P_2C = (P_2-triCenter)/norm((P_2-triCenter),2);
                M(eIdx, 13) = P_2C(1);
                M(eIdx, 14) = P_2C(2);

                end

            end

            % Determine which triangle is on the left (K) or right (L)
            % Store edge length only once
            if M(eIdx, 5) == 0
                M(eIdx, 5) = hypot(dx, dy);  % sqrt(dx^2 + dy^2)
            end

        end
    end
    M(:,8) = M(:,7)+M(:,6);
    M(:,17) = -1.*marker;
end
