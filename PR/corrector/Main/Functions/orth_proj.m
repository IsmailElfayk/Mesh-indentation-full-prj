function [P] = orth_proj(G,C1,C2)
    format long e
    
    if C1(1) ~= C2(1) && C1(2) ~= C2(2)
        a1 = (C2(2)-C1(2))/(C2(1)-C1(1));
        b1 = C1(2) - a1*C1(1);
        
        if a1*G(1)+b1 ~= G(2)
            a2 = -1/a1;
            b2 = G(2) - a2*G(1);

            p1 = (b2 - b1)/(a1 - a2);
            p2 = p1*a1 + b1;
            P = [p1,p2]; 
        else
            P = G;
        end
        
    end
    if C1(2) == C2(2)
        P = [G(1), C1(2)];
    end
    if C1(1) == C2(1)
        P =[ C1(1), G(2)];
    end

  
    
end

