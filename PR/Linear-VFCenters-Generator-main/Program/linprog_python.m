function x = linprog_python(f, A_ub, b_ub, A_eq, b_eq)

    np = py.importlib.import_module('numpy');
    opt = py.importlib.import_module('scipy.optimize');

    f = f(:);
    f_py = np.array(f);

    % Fonction interne pour convertir matrice MATLAB en liste de listes Python
    function pyList = mat2pylist(M)
        if isempty(M)
            pyList = py.None;
            return;
        end
        if isvector(M)
            if size(M,1) > 1
                M = M.';
            end
        end
        if ndims(M) ~= 2
            error('Matrice doit être 2D');
        end
        if size(M,2) ~= length(f)
            error('Nombre colonnes doit être égal à length(f)');
        end
        pyRows = py.list();
        for i=1:size(M,1)
            pyRows.append(py.list(num2cell(M(i,:))));
        end
        pyList = pyRows;
    end

    A_ub_py = mat2pylist(A_ub);
    if isempty(b_ub)
        b_ub_py = py.None;
    else
        b_ub_py = np.array(b_ub(:));
    end

    A_eq_py = mat2pylist(A_eq);
    if isempty(b_eq)
        b_eq_py = py.None;
    else
        b_eq_py = np.array(b_eq(:));
    end

    n = length(f);
    bounds_cell = cell(1,n);
    for i=1:n
        bounds_cell{i} = py.tuple({py.None, py.None});
    end
    bounds_py = py.list(bounds_cell);

    res = opt.linprog(f_py, ...
        pyargs( ...
            'A_ub', A_ub_py, ...
            'b_ub', b_ub_py, ...
            'A_eq', A_eq_py, ...
            'b_eq', b_eq_py, ...
            'bounds', bounds_py, ...
            'method', 'highs' ...
        ));

    if logical(res.get('success'))
        x_py = res.get('x');
        x = double(x_py);
    else
        warning('linprog Python a échoué : %s', char(res.get('message')));
        x = [];
    end
end


