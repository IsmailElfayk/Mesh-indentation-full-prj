function filepath = find_file_with_extension(folder, ext)
    % Finds the first file with extension ext in folder
    % folder: path to directory, e.g. './../Triangle_Files'
    % ext: file extension string, e.g. '.neigh'
    
    files = dir(fullfile(folder, ['*' ext]));
    if isempty(files)
        error('No file with extension %s found in folder %s', ext, folder);
    end
    filepath = fullfile(folder, files(1).name);
end
