function neigh = read_neigh_file(filename)
    % Open the file for reading
    fid = fopen(filename, 'r');
    if fid == -1
        error('Cannot open file: %s', filename);
    end

    % Read the header of the file
    % First two integers: [number of triangles, number of neighbors per triangle]
    header = fscanf(fid, '%d %d', 2);
    num_triangles = header(1);
    neighbors_per_triangle = header(2);

    % Read the neighbor data
    % Each row: [triangle_id, neighbor1, neighbor2, ..., neighborN]
    data = fscanf(fid, '%d', [1 + neighbors_per_triangle, num_triangles])';

    % Remove the first column (triangle IDs), keep only neighbor information
    neigh = data(:, 2:end);


    % Close the file
    fclose(fid);
end
