addpath('Functions');
% format long e


% Read mesh files
folder = './../../../Triangle_Files';
center_folder = './../../Linear-VFCenters-Generator-main/Mesh';

neigh_file = find_file_with_extension(folder, '.neigh');
edge_file = find_file_with_extension(folder, '.edge');
ele_file  = find_file_with_extension(folder, '.ele');
[folder, name, ext] = fileparts(ele_file);
node_file = find_file_with_extension(folder, '.node');
center_file = find_file_with_extension(center_folder, '.center');

neigh = read_neigh_file(neigh_file);
[edge, marker] = read_edge_file(edge_file);
[ele, attr, command] = read_ele_file(ele_file);
node = read_node_file(node_file);
[centres, mesh] = importdata(center_file);


format long e
status = 1;  % Force the first iteration
i = 1;

while status ~= 0
    folderName = sprintf('../../../%s_%d',name, i);
    [status, ~] = system(['mkdir ' folderName]);
        i = i + 1;
end


    if status == 0
        i = i-1;
        fprintf('A New Folder Was Created By The Name: "%s"\n', folderName);
        fprintf('Processing ...\n');

        %% Generate Node File
        node_path = fullfile(folderName, sprintf('Node_%s_%d.node', name, i));
        fid = fopen(node_path, 'w');
        assert(fid ~= -1, 'Failed to open node file');
        fprintf(fid, 'Node:\n');
        fprintf(fid, matrix2str(node));
        fclose(fid);

        %% Generate Center File
        center_path = fullfile(folderName, sprintf('Center_%s_%d.center',name, i));
        fid = fopen(center_path, 'w');
        assert(fid ~= -1, 'Failed to open center file');
        %C = center_generator_gravity(ele, node);
        C = centres.data;
        fprintf(fid, 'Centers:\n');
        fprintf(fid, matrix2str(C));
        fclose(fid);

        %% Generate Edge File
        edge_path = fullfile(folderName, sprintf('Edge_%s_%d.edge',name, i));
        fid = fopen(edge_path, 'w');
        assert(fid ~= -1, 'Failed to open edge file');
        M = edge_matrix2(edge, marker, ele, node, C);
        fprintf(fid, 'Edges:\n');
        M;
        fprintf(fid, matrix2str(M));
        fclose(fid);
        %% Generae Readme File
        readme_path = fullfile(folderName, sprintf('Readme_%s.txt',name));
        write_readme(readme_path, command);

        fprintf('=== END Process ===\n');
    end
    %% Add a leading column of ones

    % check_admissibility(M, node, C)
