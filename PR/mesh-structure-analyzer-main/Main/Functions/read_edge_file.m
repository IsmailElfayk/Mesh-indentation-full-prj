function [edges, markers] = read_edge_file(filename)
    % Open the file for reading
    fid = fopen(filename, 'r');
    if fid == -1
        error('Cannot open file: %s', filename);
    end

    % Read the header
    % Header format: [number of edges, has marker (0 or 1)]
    header = fscanf(fid, '%d %d', 2);
    num_edges = header(1);
    has_marker = header(2);

    % Choose reading format depending on presence of boundary markers
    if has_marker
        % Each row: [edge_id, vertex1, vertex2, marker]
        data = fscanf(fid, '%d %d %d %d', [4, num_edges])';
        edges = data(:, 2:3);    % Extract only the vertex indices
        markers = data(:, 4);    % Extract the marker values
    else
        % Each row: [edge_id, vertex1, vertex2]
        data = fscanf(fid, '%d %d %d', [3, num_edges])';
        edges = data(:, 2:3);
        markers = [];            % No markers present
    end

    % Close the file
    fclose(fid);
end
