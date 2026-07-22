function [V] = find_edge(edge, ele)
    m = size(edge, 1);
    V = [];

    for i = 1:m
        % Get the nodes of the current edge
        n1 = edge(i,1);
        n2 = edge(i,2);

        % Check if both nodes are in the triangle 'ele'
        if ismember(n1, ele) && ismember(n2, ele)
            V = [V, i];
        end
    end
end

% function V = find_edge(edge, ele)
%     is_in_ele_1 = ismember(edge(:,1), ele);
%     is_in_ele_2 = ismember(edge(:,2), ele);
%     idx = find(is_in_ele_1 & is_in_ele_2);
%     V = idx.';
% end
