function [B] = isK(edgeNumber, center ,edge,node)
    format long e
    center;

        DEB = edge(edgeNumber,1);
        FIN = edge(edgeNumber,2);
        
        X_DEB = node(DEB,1);
        Y_DEB = node(DEB,2);
        X_FIN = node(FIN,1);
        Y_FIN = node(FIN,2);
        X_center = center(1);
        Y_center = center(2);
        
        if X_DEB ~= X_FIN && Y_DEB ~= Y_FIN
        
            a = (Y_DEB-Y_FIN)/(X_DEB-X_FIN);
            b = Y_DEB - a*X_DEB;
            if X_DEB < X_FIN && Y_DEB > Y_FIN
                if a*X_center + b < Y_center
                    B = 1;
                else
                    B = 0;
                end
            end
            
            if X_DEB < X_FIN && Y_DEB < Y_FIN
                if a*X_center + b < Y_center
                    B = 1;
                else
                    B = 0;
                end
            end
            
            if X_DEB > X_FIN && Y_DEB > Y_FIN
                if a*X_center + b > Y_center
                    B = 1;
                else
                    B = 0;
                end
            end
            
            if X_DEB > X_FIN && Y_DEB < Y_FIN
                if a*X_center + b > Y_center
                    B = 1;
                else
                    B = 0;
                end
            end
        
        end
        %---------------------
        if X_DEB == X_FIN
            if Y_DEB > Y_FIN
                if X_center > X_DEB
                    B = 1;
                else
                    B = 0;
                end
            else
                if X_center < X_DEB
                    B = 1;
                else
                    B = 0;
                end
            end
        end
        %---------------------
        if Y_DEB == Y_FIN
            if X_DEB > X_FIN
                if Y_center < Y_DEB
                    B = 1;
                else
                    B = 0;
                end
            else
                if Y_center > Y_DEB
                    B = 1;
                else
                    B = 0;
                end
            end
        end
        

end




















% function B = isK(C, A,B_,dx, dy)
% 
%     % Handle vertical edge
%     if dx == 0
%         B = (dy > 0 && C(1) < A(1)) || (dy < 0 && C(1) > A(1));
%         return;
%     end
% 
%     % Handle horizontal edge
%     if dy == 0
%         B = (dx > 0 && C(2) > A(2)) || (dx < 0 && C(2) < A(2));
%         return;
%     end
% 
%     % Compute line equation y = a*x + b
%     a = dy / dx;
%     b = A(2) - a * A(1);
% 
%     % Compute y value on the line at X_center
%     y_line = a * C(1) + b;
% 
%     % Orientation-based decision
%     if dx > 0
%         B = C(2) > y_line;
%     else
%         B = C(2) < y_line;
%     end
% end


% function B = isK(edgeNumber, center, edge, node)
%     % Get the start and end points of the edge
%     p1 = node(edge(edgeNumber,1), :);
%     p2 = node(edge(edgeNumber,2), :);
% 
%     % Vector from p1 to p2 (edge direction)
%     edge_vec = p2 - p1;
% 
%     % Vector from p1 to the triangle center
%     to_center = center - p1;
% 
%     % Compute 2D cross product (scalar)
%     cross_z = edge_vec(1)*to_center(2) - edge_vec(2)*to_center(1);
% 
%     % If cross_z > 0, center lies on the left side (positive orientation)
%     B = cross_z > 0;
% end

% function B = isK(C, A, B_unused, dx, dy)
%     % isK determines if the triangle's center C is to the LEFT of
%     % the directed edge starting at A and moving in direction (dx, dy).
%     %
%     % Inputs:
%     %   C        - A 2-element vector [Cx, Cy] representing the triangle center.
%     %   A        - A 2-element vector [Ax, Ay] representing the start of the edge.
%     %   B_unused - This input (B_) is not used as dx and dy directly define
%     %              the vector from A.
%     %   dx       - The x-component of the direction vector of the edge (from A).
%     %   dy       - The y-component of the direction vector of the edge (from A).
%     %
%     % Output:
%     %   B        - A boolean value; true if C is to the left of the edge,
%     %              false otherwise (i.e., right or on the line).
% 
%     % Vector from A to C: AC_x = C(1) - A(1), AC_y = C(2) - A(2)
%     AC_x = C(1) - A(1);
%     AC_y = C(2) - A(2);
% 
%     % The 2D cross product of vector (dx, dy) and vector (AC_x, AC_y).
%     % Formula: V1.x * V2.y - V1.y * V2.x
%     % Here, V1 is (dx, dy) and V2 is (AC_x, AC_y).
%     val = (dx * AC_y) - (dy * AC_x);
% 
%     % If val > 0, C is to the left of the directed line (A to A+[dx,dy]).
%     % Otherwise (val <= 0), C is to the right or on the line.
%     B = (val > 0);
% end