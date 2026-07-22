function [M] = center_generator(ele, node)
    format long e
    m = size(ele, 1);  % Number of elements (rows in ele)
    M = zeros(m, 2);  
    for i = 1:m
        ele1 = ele(i, 1);
        ele2 = ele(i, 2);
        ele3 = ele(i, 3);
        M(i,:) = [(node(ele1,1)+node(ele2,1)+node(ele3,1))/3     (node(ele1,2)+node(ele2,2)+node(ele3,2))/3];
    end
end
