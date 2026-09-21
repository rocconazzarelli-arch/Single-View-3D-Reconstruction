function [outputFeatures] = ManualExtraction(image_path)
%% Function Used to Extract Manually the main geometrical features

    %% READ AND PLOT THE IMAGE

    % Upload the image
    I = imread(image_path);

    % Building the figure in order to plot the main features
    figure('Name', 'Features Extracted');

    % Plot the image
    imshow(I, 'InitialMagnification', 'fit');

    % Title the image
    title('Features Extracted');
    
    % Hold on the image to plot the features later
    hold on;

    % Size of the markers
    FNT_SZ = 12;
    
    %% PLOT AND SAVE THE SEMI-CURVE S
    
    % Load pre-selected xc and yc coordinates
    load('xs_Spoints_coordinates.mat', "xs");
    load('ys_Spoints_coordinates.mat', "ys");
    
    % Manual points for the semi-curve
    semiCurvePoints = [xs(1:15), ys(1:15)];
    semiText = [xs(16), ys(16)];

    % Remove duplicate points and sort by the x-coordinate
    uniqueSemiPoints = unique(semiCurvePoints, 'rows', 'stable');
    sortedSemiPoints = sortrows(uniqueSemiPoints, 1);

    % Extract x and y coordinates
    xSemi = sortedSemiPoints(:, 1);
    ySemi = sortedSemiPoints(:, 2);

    % Construct the matrix for conic fitting
    matrixSemi = [xSemi.^2, xSemi.* ySemi, ySemi.^2, xSemi, ySemi, ones(size(xSemi))];

    % Compute conic parameters using Singular Value Decomposition (SVD)
    [~, ~, vSemi] = svd(matrixSemi, 0);
    paramsSemi = vSemi(:, end); 

    % Store semi-ellipse parameters
    coeffSemi.A = paramsSemi(1);
    coeffSemi.B = paramsSemi(2);
    coeffSemi.C = paramsSemi(3);
    coeffSemi.D = paramsSemi(4);
    coeffSemi.E = paramsSemi(5);
    coeffSemi.F = paramsSemi(6);

    % Calculate the center of the semi-ellipse
    denomSemi = coeffSemi.B^2 - 4 * coeffSemi.A * coeffSemi.C;
    centerSemi.x = (2 * coeffSemi.C * coeffSemi.D - coeffSemi.B * coeffSemi.E) / denomSemi;
    centerSemi.y = (2 * coeffSemi.A * coeffSemi.E - coeffSemi.B * coeffSemi.D) / denomSemi;
    
    %Evaluation of the conic at the center
    ConicAtCenter = coeffSemi.A * centerSemi.x ^ 2 + ...
                    coeffSemi.B * centerSemi.x * centerSemi.y + ...
                    coeffSemi.C * centerSemi.y ^ 2 + ...
                    coeffSemi.D * centerSemi.x + ...
                    coeffSemi.E * centerSemi.y + ...
                    coeffSemi.F;

    % Compute the semi-major and semi-minor axes
    matrixQ = [coeffSemi.A, coeffSemi.B / 2; coeffSemi.B / 2, coeffSemi.C];
    [eigenVectors, eigenValues] = eig(matrixQ);
    lambda1 = eigenValues(1, 1);
    lambda2 = eigenValues(2, 2);
    
    % Compute the lenghts of the semiaxes of the semicurve
    scalefactor1 = -ConicAtCenter / lambda1;
    scalefactor2 = -ConicAtCenter / lambda2;
    semiAxes.major = sqrt(abs(scalefactor1));
    semiAxes.minor = sqrt(abs(scalefactor2));

    % Plot the Semi-Curve on the Image
    % Compute rotation angle using eigenvector components

    vxRot = eigenVectors(1,1); 
    vyRot = eigenVectors(2,1); 
    angleRot = atan2(vyRot, vxRot); 

    % Parametric equation for the top semi-ellipse (t in [0, pi])
    tValues = linspace(0, pi, 280); 
    xSemiEll = semiAxes.major * cos(tValues); 
    ySemiEll = semiAxes.minor * sin(tValues); 

    % Define the rotation matrix
    rotationMat = [cos(angleRot), -sin(angleRot); 
                   sin(angleRot),  cos(angleRot)];

    % Apply the rotation and compute the final coordinates
    rotatedCoords = rotationMat * [xSemiEll; ySemiEll];
    xSemiCurve = rotatedCoords(1, :) + centerSemi.x; 
    ySemiCurve = rotatedCoords(2, :) + centerSemi.y; 

    % Plot the semi-ellipse
    plot(xSemiCurve, ySemiCurve, 'r-', 'LineWidth', 2); 

    % Label the semi-curve S
    text(semiText(1), semiText(2), 'S','Color', 'r', 'FontSize', FNT_SZ, 'FontWeight', 'bold','HorizontalAlignment', 'center', 'VerticalAlignment', 'middle');

    %% PLOT AND SAVE THE RELEVANT LINES

    % Load pre-selected x and y coordinates
    load('x_linespoints_coordinates.mat', "x");
    load('y_linespoints_coordinates.mat', "y");
   

    % Define the relevant points
    a=[x(2);y(2);1];
    b=[x(3);y(3);1];
    c=[x(4);y(4);1];
    d=[x(5);y(5);1];
    e=[x(6);y(6);1];
    f=[x(7);y(7);1];
    g=[x(8);y(8);1];
    h=[x(9);y(9);1];
    i=[x(10);y(10);1];
    j=[x(11);y(11);1];
    k=[x(12);y(12);1];
    n=[x(13);y(13);1];
    o=[x(14);y(14);1];
    p=[x(15);y(15);1];
    q=[x(16);y(16);1];
    r=[x(17);y(17);1];
    s=[x(18);y(18);1];
    t=[x(19);y(19);1];
    

    %Algebric definition of the relevant lines
    l1 = cross(b,e);
    l2 = cross(a,h);
    l3 = cross(i,j);

    m1 = cross(q,k);
    m2 = cross(r,n);
    m3 = cross(s,o);
    m4 = cross(t,p);
    m5 = cross(a,i);
    m6 = cross(h,j);

    h1 = cross(a,b);
    h2 = cross(c,f);
    h3 = cross(g,d);
    h4 = cross(e,h);
    
    % Saving lines for the main code using an other struct
    relevantLines = struct( ...
        'l1', struct('x', l1(1), 'y', l1(2), 'z', l1(3)), ...
        'l2', struct('x', l2(1), 'y', l2(2), 'z', l2(3)), ...
        'l3', struct('x', l3(1), 'y', l3(2), 'z', l3(3)), ...
        'm1', struct('x', m1(1), 'y', m1(2), 'z', m1(3)), ...
        'm2', struct('x', m2(1), 'y', m2(2), 'z', m2(3)), ...
        'm3', struct('x', m3(1), 'y', m3(2), 'z', m3(3)), ...
        'm4', struct('x', m4(1), 'y', m4(2), 'z', m4(3)), ...
        'm5', struct('x', m5(1), 'y', m5(2), 'z', m5(3)), ...
        'm6', struct('x', m6(1), 'y', m6(2), 'z', m6(3)), ...
        'h1', struct('x', h1(1), 'y', h1(2), 'z', h1(3)), ...
        'h2', struct('x', h2(1), 'y', h2(2), 'z', h2(3)), ...
        'h3', struct('x', h3(1), 'y', h3(2), 'z', h3(3)), ...
        'h4', struct('x', h4(1), 'y', h4(2), 'z', h4(3))...
    );

    % l1
    b1 = b(1)/b(3);
    b2 = b(2)/b(3);
    e1 = e(1)/e(3);
    e2 = e(2)/e(3);
    mid_x = (b1 + e1) / 2;
    mid_y = (b2 + e2) / 2;
    plot([b1, e1], [b2, e2], 'r-', 'LineWidth', 2);
    text(mid_x, mid_y, 'l1', 'FontSize', FNT_SZ, 'Color', 'r');


    % l2
    a1 = a(1)/a(3);
    a2 = a(2)/a(3);
    mid_x = (a1 + h(1)/h(3)) / 2;
    mid_y = (a2 + h(2)/h(3)) / 2;
    plot([a1, h(1)/h(3)], [a2, h(2)/h(3)], 'r-', 'LineWidth', 2);
    text(mid_x, mid_y, 'l2', 'FontSize', FNT_SZ, 'Color', 'r');


    % l3
    i1 = i(1)/i(3);
    i2 = i(2)/i(3);
    j1 = j(1)/j(3);
    j2 = j(2)/j(3);
    mid_x = (i1 + j1) / 2;
    mid_y = (i2 + j2) / 2;
    plot([i1, j1], [i2, j2], 'r-', 'LineWidth', 2);
    text(mid_x, mid_y, 'l3', 'FontSize', FNT_SZ, 'Color', 'r');


    % m1
    k1 = k(1)/k(3);
    k2 = k(2)/k(3);
    q1 = q(1)/q(3);
    q2 = q(2)/q(3);
    mid_x = (q1 + k1) / 2;
    mid_y = (q2 + k2) / 2;
    plot([q1, k1], [q2, k2], 'b-', 'LineWidth', 2);
    text(mid_x, mid_y, 'm1', 'FontSize', FNT_SZ, 'Color', 'b');


    % m2
    r1 = r(1)/r(3);
    r2 = r(2)/r(3);
    n1 = n(1)/n(3);
    n2 = n(2)/n(3);
    mid_x = (r1 + n1) / 2;
    mid_y = (r2 + n2) / 2;
    plot([r1, n1], [r2, n2], 'b-', 'LineWidth', 2);
    text(mid_x, mid_y, 'm2', 'FontSize', FNT_SZ, 'Color', 'b');


    % m3
    s1 = s(1)/s(3);
    s2 = s(2)/s(3);
    o1 = o(1)/o(3);
    o2 = o(2)/o(3);
    mid_x = (o1 + s1) / 2;
    mid_y = (o2 + s2) / 2;
    plot([s1, o1], [s2, o2], 'b-', 'LineWidth', 2);
    text(mid_x, mid_y, 'm3', 'FontSize', FNT_SZ, 'Color', 'b');


    % m4
    p1 = p(1)/p(3);
    p2 = p(2)/p(3);
    t1 = t(1)/t(3);
    t2 = t(2)/t(3);
    mid_x = (t1 + p1) / 2;
    mid_y = (t2 + p2) / 2;
    plot([p1, t1], [p2, t2], 'b-', 'LineWidth', 2);
    text(mid_x, mid_y, 'm4', 'FontSize', FNT_SZ, 'Color', 'b');


    % m5
    i1 = i(1)/i(3);
    i2 = i(2)/i(3);
    mid_x = (a1 + i1) / 2;
    mid_y = (a2 + i2) / 2;
    plot([a1, i1], [a2, i2], 'b-', 'LineWidth', 2);
    text(mid_x, mid_y, 'm5', 'FontSize', FNT_SZ, 'Color', 'b');


    % m6
    j1 = j(1)/j(3);
    j2 = j(2)/j(3);
    mid_x = (j1 + h(1)/h(3)) / 2;
    mid_y = (j2 + h(2)/h(3)) / 2;
    plot([j1, h(1)/h(3)], [j2, h(2)/h(3)], 'b-', 'LineWidth', 2);
    text(mid_x, mid_y, 'm6', 'FontSize', FNT_SZ, 'Color', 'b');


    % h1
    mid_x = (a1 + b1) / 2;
    mid_y = (a2 + b2) / 2;
    plot([a1, b1], [a2, b2], 'g-', 'LineWidth', 2);
    text(mid_x, mid_y, 'h1', 'FontSize', FNT_SZ, 'Color', 'g');


    % h2
    f1 = f(1)/f(3);
    f2 = f(2)/f(3);
    c1 = c(1)/c(3);
    c2 = c(2)/c(3);
    mid_x = (c(1)/c(3) + f1) / 2;
    mid_y = (c(2)/c(3) + f2) / 2;
    plot([c(1)/c(3), f1], [c(2)/c(3), f2], 'g-', 'LineWidth', 2);
    text(mid_x, mid_y, 'h2', 'FontSize', FNT_SZ, 'Color', 'g');


    % h3
    d1 = d(1)/d(3);
    d2 = d(2)/d(3);
    g1 = g(1)/g(3);
    g2 = g(2)/g(3);
    mid_x = (g1 + d1) / 2;
    mid_y = (g2 + d2) / 2;
    plot([g1, d1], [g2, d2], 'g-', 'LineWidth', 2);
    text(mid_x, mid_y, 'h3', 'FontSize', FNT_SZ, 'Color', 'g');


    % h4
    mid_x = (h(1)/h(3) + e1) / 2;
    mid_y = (h(2)/h(3) + e2) / 2;
    plot([e1, h(1)/h(3)], [e2, h(2)/h(3)], 'g-', 'LineWidth', 2);
    text(mid_x, mid_y, 'h4', 'FontSize', FNT_SZ, 'Color', 'g');

    hold on;

    
    %% PLOT AND SAVE THE ELLIPSE C

    % Load pre-selected xc and yc coordinates
    load('xc_Cpoints_coordinates.mat', "xc");
    load('yc_Cpoints_coordinates.mat', "yc");
    
    % Define points of the ellipse
    ellipsePoints = [xc(1), yc(1); xc(2), yc(2); xc(3), yc(3); xc(4), yc(4); xc(5), yc(5)];

    % Separate x and y coordinates
    xEll = ellipsePoints(:, 1);
    yEll = ellipsePoints(:, 2);

    % Construct the matrix for conic fitting
    matrixEllipse = [xEll.^2, xEll .* yEll, yEll.^2, xEll, yEll];
    rhs = - ones(5, 1); 
    paramsEll = matrixEllipse \ rhs;

    % Store conic parameters
    coeffEll.A = paramsEll(1);
    coeffEll.B = paramsEll(2);
    coeffEll.C = paramsEll(3);
    coeffEll.D = paramsEll(4);
    coeffEll.E = paramsEll(5);
    coeffEll.F = 1;

    % Generate a grid for plotting
    xGridRange = min(xEll) - 50:max(xEll) + 50;
    yGridRange = min(yEll) - 50:max(yEll) + 50;
    [gridX, gridY] = meshgrid(xGridRange, yGridRange);
    Z = coeffEll.A * gridX.^2 + coeffEll.B * gridX .* gridY + ...
        coeffEll.C * gridY.^2 + coeffEll.D * gridX + coeffEll.E * gridY + coeffEll.F;

    % Draw the ellipse and the center of the ellipse through the
    % computation of the mean of the points pf the ellipse

    % Draw the ellipse
    contour(gridX, gridY, Z, [0 0], 'r', 'LineWidth', 2);
    
    % Ellipse rough center for plotting
    ellipscenterx = xc(6);
    ellipscentery = yc(6);

    % Plot the ellipse's name at the center of the ellipse
    text(ellipscenterx, ellipscentery, 'C', 'Color', 'r', 'FontSize', FNT_SZ, 'FontWeight', 'bold','HorizontalAlignment', 'center', 'VerticalAlignment', 'middle');
    hold on;

    %% LABEL THE POINTS AND OUTPUT THE MAIN FEATURES

    %Label the points on the image
    text(a(1), a(2), 'a', 'FontSize', FNT_SZ, 'Color', 'w', 'FontWeight', 'bold', 'HorizontalAlignment', 'center');
    text(b(1), b(2), 'b', 'FontSize', FNT_SZ, 'Color', 'w', 'FontWeight', 'bold', 'HorizontalAlignment', 'center');
    text(c(1), c(2), 'c', 'FontSize', FNT_SZ, 'Color', 'w', 'FontWeight', 'bold', 'HorizontalAlignment', 'center');
    text(d(1), d(2), 'd', 'FontSize', FNT_SZ, 'Color', 'w', 'FontWeight', 'bold', 'HorizontalAlignment', 'center');
    text(e(1), e(2), 'e', 'FontSize', FNT_SZ, 'Color', 'w', 'FontWeight', 'bold', 'HorizontalAlignment', 'center');
    text(f(1), f(2), 'f', 'FontSize', FNT_SZ, 'Color', 'w', 'FontWeight', 'bold', 'HorizontalAlignment', 'center');
    text(g(1), g(2), 'g', 'FontSize', FNT_SZ, 'Color', 'w', 'FontWeight', 'bold', 'HorizontalAlignment', 'center');
    text(h(1), h(2), 'h', 'FontSize', FNT_SZ, 'Color', 'w', 'FontWeight', 'bold', 'HorizontalAlignment', 'center');
    text(i(1), i(2), 'i', 'FontSize', FNT_SZ, 'Color', 'w', 'FontWeight', 'bold', 'HorizontalAlignment', 'center');
    text(j(1), j(2), 'j', 'FontSize', FNT_SZ, 'Color', 'w', 'FontWeight', 'bold', 'HorizontalAlignment', 'center');
    text(k(1), k(2), 'k', 'FontSize', FNT_SZ, 'Color', 'w', 'FontWeight', 'bold', 'HorizontalAlignment', 'center');
    text(n(1), n(2), 'n', 'FontSize', FNT_SZ, 'Color', 'w', 'FontWeight', 'bold', 'HorizontalAlignment', 'center');
    text(o(1), o(2), 'o', 'FontSize', FNT_SZ, 'Color', 'w', 'FontWeight', 'bold', 'HorizontalAlignment', 'center');
    text(p(1), p(2), 'p', 'FontSize', FNT_SZ, 'Color', 'w', 'FontWeight', 'bold', 'HorizontalAlignment', 'center');
    text(q(1), q(2) + 40, 'q', 'FontSize', FNT_SZ, 'Color', 'w', 'FontWeight', 'bold', 'HorizontalAlignment', 'center');
    text(r(1), r(2) + 40, 'r', 'FontSize', FNT_SZ, 'Color', 'w', 'FontWeight', 'bold', 'HorizontalAlignment', 'center');
    text(s(1), s(2) + 40, 's', 'FontSize', FNT_SZ, 'Color', 'w', 'FontWeight', 'bold', 'HorizontalAlignment', 'center');
    text(t(1), t(2) + 40, 't', 'FontSize', FNT_SZ, 'Color', 'w', 'FontWeight', 'bold', 'HorizontalAlignment', 'center');
    
    % Save the annotated figure as an image
    saveas(gcf, 'Exctracted_Features_Image.png'); % Save as PNG
    
    % Save results into a struct
    outputFeatures.Lines = relevantLines;
    outputFeatures.EllipseC = coeffEll;
    outputFeatures.SemiCurveS = struct('Coefficients', coeffSemi, 'Center', centerSemi, 'Axes', semiAxes, 'Points', semiCurvePoints);
end
