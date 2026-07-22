function [A] = orth_matrix(m)

edgeM = m.edge;
internEdgeIndex = [];
% determinig interne edges
for i=1:size(edgeM,1)
    if edgeM(i,m.LABEL) == 0
        internEdgeIndex = [internEdgeIndex i];
    end
end
%---------
 N = m.nb_ele;
A = zeros(length(internEdgeIndex), N*2);

    for i=1: length(internEdgeIndex)
        edgeIndex = internEdgeIndex(i);
        K = edgeM(edgeIndex, m.K);
        L = edgeM(edgeIndex, m.L);
        DEB = edgeM(edgeIndex, m.DEB);
        FIN = edgeM(edgeIndex, m.FIN);

           if m.node(DEB,1) ~= m.node(FIN,1) && m.node(DEB,2) ~= m.node(FIN,2)
                a = (m.node(DEB,2) - m.node(FIN,2))/(m.node(DEB,1)-m.node(FIN,1));
                
                A(i, K+N) = 1;
                A(i, L+N) = -1;
                A(i, K) = 1/a;
                A(i, L) = -1/a;
           else
               if m.node(DEB,1) == m.node(FIN,1)
                A(i, K + N) = 1;
                A(i, L + N) = -1;
               end
               if m.node(DEB,2) == m.node(FIN,2)
                A(i, K) = 1;
                A(i, L) = -1;
               end


           end
    end
end