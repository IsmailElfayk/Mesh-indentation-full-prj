function [T] = otherTriNum(i, DEB, FIN, ele)
    format long e
    m = size(ele, 1);
    T = 0;
    j = 1;

    while (T == 0 && j <= m)
        if j ~= i
            nodes = ele(j,:);  % nodes of triangle j
            if ismember(DEB, nodes) && ismember(FIN, nodes)
                T = j;  % Found the other triangle sharing this edge
            end
        end
        j = j + 1;
    end
end
