function [B,b] = mem_matrix(m)

edgeM = m.edge;

%---------
 N = m.nb_ele;
B = zeros(m.nb_ele*3 , m.nb_ele*2);
b = zeros(m.nb_ele*3, 1);
i=1;
j=1;
while i <= size(edgeM,1)
    K = edgeM(i, m.K);
    L = edgeM(i, m.L);
    DEB = edgeM(i, m.DEB);
    FIN = edgeM(i, m.FIN);

    if m.node(DEB,1) ~= m.node(FIN,1) && m.node(DEB,2) ~= m.node(FIN,2)
        a = (m.node(DEB,2) - m.node(FIN,2))/(m.node(DEB,1)-m.node(FIN,1));
        b2 = m.node(DEB,2) - a*m.node(DEB,1);
    
        if m.centre(K, 2) > m.centre(K,1)*a + b2
            B(j, K) = a;
            B(j, K+N) = -1;
            b(j) = -b2;
        else
            B(j, K) = -a;
            B(j, K+N) = 1;
            b(j) = b2;
        end
        if L > 0
            j = j+1;
            if m.centre(L, 2) > m.centre(L,1)*a + b2
                B(j, L) = a;
                B(j, L+N) = -1;
                b(j) = -b2;
            else
                B(j, L) = -a;
                B(j, L+N) = 1;
                b(j) = b2;
            end
    
        end

    else
        if m.node(DEB,1) == m.node(FIN,1)
            if m.centre(K,1) > m.node(DEB,1)
                B(j, K) = -1;
                b(j) = -m.node(DEB,1);
            else
                B(j, K) = 1;
                b(j) = m.node(DEB,1);
            end
            if L > 0
                j = j+1;
                if m.centre(L,1) > m.node(DEB,1)
                    B(j, L) = -1;
                    b(j) = -m.node(DEB,1);
                else
                    B(j, L) = 1;
                    b(j) = m.node(DEB,1);
                end
                
            end
        end
        if m.node(DEB,2) == m.node(FIN,2)
            if m.centre(K,2) > m.node(DEB,2)
                B(j, K+N) = -1;
                b(j) = -m.node(DEB,2);
            else
                B(j, K+N) = 1;
                b(j) = m.node(DEB,2);
            end
            if L > 0
                j = j+1;
                if m.centre(L,2) > m.node(DEB,2)
                    B(j, L+N) = -1;
                    b(j) = -m.node(DEB,2);
                else
                    B(j, L+N) = 1;
                    b(j) = m.node(DEB,2);
                end
                
            end
        end
    end
i=i+1;
j=j+1;
end




end