function [points, markers] = read_node_file(filename)
    % Open the file for reading
    fid = fopen(filename, 'r');
    if fid == -1
        error('Cannot open file: %s', filename);
    end

    % Read the header
    % Header format: [number of points, dimension, number of attributes, has marker (0 or 1)]
    header = fscanf(fid, '%d %d %d %d', 4);
    num_points = header(1);
    dim = header(2);
    num_attr = header(3);
    has_marker = header(4);

    % Total number of columns per line: index + coordinates + attributes + optional marker
    cols = 1 + dim + num_attr + has_marker;

    % Read all lines at once
    % Each row: [point_id, x, y, (attributes...), (marker)]
    data = fscanf(fid, '%f', [cols, num_points])';

    % Extract only the point coordinates
    points = data(:, 2:1+dim);

    % Extract marker values if present
    if has_marker
        markers = data(:, end);
    else
        markers = [];
    end

    % Close the file
    fclose(fid);
end
