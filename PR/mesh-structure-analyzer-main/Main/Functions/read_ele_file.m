function [elements, attributes, command] = read_ele_file(filename)
    % Open the file for reading
    fid = fopen(filename, 'r');
    if fid == -1
        error('Cannot open file: %s', filename);
    end

    % Read the header
    header = fscanf(fid, '%d %d %d', 3);
    num_elements = header(1);
    nodes_per_element = header(2);
    num_attr = header(3);

    cols = 1 + nodes_per_element + num_attr;

    % Read all element data at once
    data = fscanf(fid, '%d', [cols, num_elements])';

    elements = data(:, 2:1+nodes_per_element);

    if num_attr > 0
        attributes = data(:, 2+nodes_per_element:end);
    else
        attributes = [];
    end

    % Read the remaining lines (e.g. last line as command)
    % Skip any blank lines first
    command = '';
    while ~feof(fid)
        tline = fgetl(fid);
        if ischar(tline) && ~isempty(strtrim(tline))
            command = tline; % overwrite command with last non-empty line
        end
    end

    fclose(fid);
end
