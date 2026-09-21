function IAC = get_IAC(l_infs, vps, vp1s, vp2s, H)
%% Computes the Image of the Absolute Conic (IAC) based on:
%   - l_infs: imaged lines at infinity
%   - vps: vanishing points corresponding to l_infs
%   - vp1s, vp2s: orthogonal vanishing points
%   - H: homography to estimate circular points
%   Assumes IAC matrix form [a 0 b; 0 1 c; b c d].

% Initialize symbolic variables and IAC matrix
syms a b c d;
omega = [a 0 b; 0 1 c; b c d];

% Initialize matrices for linear constraints
X = [];
Y = [];

% Add constraints from lines at infinity and vanishing points
for ii = 1:size(l_infs, 2)
    li = l_infs(:, ii); % Line at infinity
    lx = [0 -li(3) li(2); li(3) 0 -li(1); -li(2) li(1) 0]; % Cross product matrix
    xi = vps(:, ii); % Vanishing point
    eqn = [lx(1, :) * omega * xi == 0, lx(2, :) * omega * xi == 0];
    [A, y] = equationsToMatrix(eqn, [a, b, c, d]);
    X = [X; double(A)];
    Y = [Y; double(y)];
end

% Add constraints from orthogonal vanishing points
for ii = 1:size(vp1s, 2)
    vi = vp1s(:, ii); % Vanishing point 1
    ui = vp2s(:, ii); % Vanishing point 2
    eqn = vi.' * omega * ui == 0;
    [A, y] = equationsToMatrix(eqn, [a, b, c, d]);
    X = [X; double(A)];
    Y = [Y; double(y)];
end

% Add constraints from homography if provided
if ~isempty(H)
    h1 = H(:, 1); % First column of homography
    h2 = H(:, 2); % Second column of homography
    eqn = [h1.' * omega * h2 == 0, h1.' * omega * h1 == h2.' * omega * h2];
    [A, y] = equationsToMatrix(eqn, [a, b, c, d]);
    X = [X; double(A)];
    Y = [Y; double(y)];
end

% Solve the linear system to estimate IAC parameters
lm = fitlm(X, Y, 'y ~ x1 + x2 + x3 + x4 - 1');
W = lm.Coefficients.Estimate;

% Construct the IAC matrix
IAC = double([W(1) 0 W(2); 0 1 W(3); W(2) W(3) W(4)]);

end