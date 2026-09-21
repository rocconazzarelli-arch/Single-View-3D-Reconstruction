%%%%%%%% MATLAB CODE FOR THE IACV'S HOMEWORK by Rocco Nazzarelli%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 

% Clear the workspace and the figures
clear; 
close all;


%% UPLOAD THE IMAGE 

% UpLoad the image
I = imread("Homework Image.jpg");


%% SELECT THE POINTS FOR THE MAIN LINES 
% Plot the image
figure('Name','Lines Points Selection');
title('Lines Points Selection', 'FontSize', 14, 'Color', 'black');
imshow(I);

% Zoom the image to take the points better
zoom on;
pan on;

% Select on the image the lines points
hold on;
[x, y] = getpts();

% Save points in homogenoeous coordinates (I have identified 18 relevant
% points) as matlab file

save('x_linespoints_coordinates.mat', "x");
save('y_linespoints_coordinates.mat', "y");

% Close the image
hold off;


%% SELECT THE POINTS FOR THE SEMI-CURVE S
% Plot the image
figure('Name','Semi-Curve S Points Selection');
title('Semi-Curve S Points Selection', 'FontSize', 14, 'Color', 'black');
imshow(I);

% Select on the image the semi-curve S points
hold on;
[xs, ys] = getpts();

% Save points in homogenoeous coordinates (I have identified 16 relevant
% points) as matlab file

save('xs_Spoints_coordinates.mat', "xs");
save('ys_Spoints_coordinates.mat', "ys");

% Close the image
hold off;


%% SELECT THE POINTS FOR THE ELLIPSE C 
% Plot the image
figure('Name','Ellipse C Points Selection');
title('Ellipse C Points Selection', 'FontSize', 14, 'Color', 'black');
imshow(I);

% Select on the image the ellipse C points
hold on;
[xc, yc] = getpts();

% Save points in homogenoeous coordinates (I have identified 6 relevant
% points) as matlab file

save('xc_Cpoints_coordinates.mat', "xc");
save('yc_Cpoints_coordinates.mat', "yc");

% Close the image
hold off;

%% MANUAL EXTRACTION OF THA MAIN GEOMETRICAL FEATURES


% Extract the features manually and store them in the variable struct 'features' and
% then we show the resulting featured image

[features] = ManualExtraction("Homework Image.jpg");



%% AUTOMATIC EXTRACTION OF THE MAIN GEOMETRICAL FEATURES

% Extract the features automatically using the main techniques that we have studied such
% as the Canny Method (to detecting edges), Hough Transform (to detect the
% lines), Harris Method and Minimum Eigenvalue Corner Detection Method (to
% detect the corners). At the end the function plots the resuls obtained
% without returning anything

AutomaticExtraction("Homework Image.jpg");



%% RELEVANT LINES AND POINTS

% Define the points because they will be usefull later

% Load pre-selected xc and yc coordinates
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

% li
l1 = [features.Lines.l1.x, features.Lines.l1.y, features.Lines.l1.z];
l2 = [features.Lines.l2.x, features.Lines.l2.y, features.Lines.l2.z];
l3 = [features.Lines.l3.x, features.Lines.l3.y, features.Lines.l3.z];

% mi
m1 = [features.Lines.m1.x, features.Lines.m1.y, features.Lines.m1.z];
m2 = [features.Lines.m2.x, features.Lines.m2.y, features.Lines.m2.z];
m3 = [features.Lines.m3.x, features.Lines.m3.y, features.Lines.m3.z];
m4 = [features.Lines.m4.x, features.Lines.m4.y, features.Lines.m4.z];
m5 = [features.Lines.m5.x, features.Lines.m5.y, features.Lines.m5.z];
m6 = [features.Lines.m6.x, features.Lines.m6.y, features.Lines.m6.z];

% hi
h1 = [features.Lines.h1.x, features.Lines.h1.y, features.Lines.h1.z];
h2 = [features.Lines.h2.x, features.Lines.h2.y, features.Lines.h2.z];
h3 = [features.Lines.h3.x, features.Lines.h3.y, features.Lines.h3.z];
h4 = [features.Lines.h4.x, features.Lines.h4.y, features.Lines.h4.z];



%% VANISHING POINTS AND VANISHING LINE

% Load the image
I = imread('Homework Image.jpg');
figure();
imshow(I);
hold on;
axis on;
axis image;
title('Vanishing Points and Vanishing Line', 'FontSize', 14, 'Color', 'black');

% Compute the 3 vanishing points in homogeneous cooridnates

% Intersections of the mi's lines
v1 = cross(m1, m4);
v1 = v1./ v1(3);

% Intersections of the li's lines
v2 = cross(l1, l3);
v2 = v2./ v2(3);

% Intersections of the hi's lines
v3 = cross(h1, h4);
v3 = v3./ v3(3);

% Plot the lines which connect the vanishing points and the main points

% Blue lines for the mi's lines
plot([a(1), v1(1)], [a(2), v1(2)], 'c-', 'LineWidth', 2);
plot([h(1), v1(1)], [h(2), v1(2)], 'c-', 'LineWidth', 2);
plot([q(1), v1(1)], [q(2), v1(2)], 'c-', 'LineWidth', 2);
plot([c(1), v1(1)], [c(2), v1(2)], 'c-', 'LineWidth', 2);
plot([d(1), v1(1)], [d(2), v1(2)], 'c-', 'LineWidth', 2);
plot([e(1), v1(1)], [e(2), v1(2)], 'c-', 'LineWidth', 2);

% Red lines for the li's lines
plot([b(1), v2(1)], [b(2), v2(2)], 'r-', 'LineWidth', 2);
plot([a(1), v2(1)], [a(2), v2(2)], 'r-', 'LineWidth', 2);
plot([i(1), v2(1)], [i(2), v2(2)], 'r-', 'LineWidth', 2);

% Green lines for the hi's lines
plot([a(1), v3(1)], [a(2), v3(2)], 'g-', 'LineWidth', 2);
plot([f(1), v3(1)], [f(2), v3(2)], 'g-', 'LineWidth', 2);
plot([g(1), v3(1)], [g(2), v3(2)], 'g-', 'LineWidth', 2);
plot([h(1), v3(1)], [h(2), v3(2)], 'g-', 'LineWidth', 2);


% Plot the vanishing points found

% v1
va1 = plot(v1(1), v1(2), 'co', 'MarkerSize', 10, 'LineWidth', 2);
text(v1(1), v1(2) + 40, 'Van1', 'Color', 'cyan', 'FontSize', 12, 'FontWeight', 'bold', 'HorizontalAlignment', 'center');

% v2
va2 = plot(v2(1), v2(2), 'ro', 'MarkerSize', 10, 'LineWidth', 2);
text(v2(1), v2(2) + 40, 'Van2', 'Color', 'red', 'FontSize', 12, 'FontWeight', 'bold', 'HorizontalAlignment', 'center');

% v3
va3 = plot(v3(1), v3(2), 'go', 'MarkerSize', 10, 'LineWidth', 2);
text(v3(1) + 100, v3(2)+ 50, 'Van3', 'Color', 'green', 'FontSize', 12, 'FontWeight', 'bold', 'HorizontalAlignment', 'center');

% Compute the vanishing line
vanLine = cross(v1, v2);

% Homogeneous coordinates
vanLine = vanLine./vanLine(3);

% Plot the vanishing line
vaL = plot([v1(1), v2(1)], [v1(2), v2(2)], 'b--', 'LineWidth', 2);

% Label the vanishing line
middle = [(v1(1) + v2(1))/2, (v1(2) + v2(2))/2]; % Midpoint of the line at infinity
text(middle(1)+ 50, middle(2) + 50, 'VanLine', 'Color', 'blu', 'FontSize', 14, 'FontWeight', 'bold', 'HorizontalAlignment', 'center');

% Legend
legend([va1, va2, va3, vaL],{'Vanishing Point 1', 'Vanishing Point 2', 'Vanishing Point 3', 'Line at the infinity'}, 'Location', 'best');

% Save the figure as an image
saveas(gcf, 'VanPoints and VanLine Image.png');

hold off;


%% AFFINE RECTIFICATION

% Build the affine rectification matrix
H_affine = [eye(2) , zeros(2,1); vanLine(:)'];
tform = projective2d( H_affine' );

% Check if the vanLine is mapped into itself
disp(inv(H_affine)' * vanLine');

% This is needed to scale the image in order to show the whole image and not just a part
scale_fact = 12;
output_size = round(size(I) * scale_fact);
ref_original = imref2d(size(I)); 
ref_expanded = imref2d(output_size); 

% Perform the transformation
affine_I = imwarp(I, tform, "OutputView", ref_expanded);

% Plot the Affine Image
figure();
imshow(affine_I);
title('Affine Rectification Image');

% Save the figure as an image
saveas(gcf, 'Affine_Rectification_Image.png');


%% METRIC RECTIFICATION

% Algebraic parameters of the ellipse
parAlg = [features.EllipseC.A, features.EllipseC.B, features.EllipseC.C, ...
          features.EllipseC.D, features.EllipseC.E, features.EllipseC.F];

% Convert algebraic parameters to geometric parameters
parGeo = AtoG(parAlg);

% Unpack the algebraic parameters of the conic
[aa, bb, cc, dd, ee, ff] = deal(parAlg(1), parAlg(2), ...
                          parAlg(3), parAlg(4), ...
                          parAlg(5), parAlg(6));

% Build and normalize the conic matrix
C = [ aa    bb/2  dd/2;
      bb/2  cc    ee/2;
      dd/2  ee/2  ff   ];
C = C ./ C(3, 3); % Normalize by bottom-right element

% Define symbolic variables for solving

syms 'x';
syms 'y';


% Conic equation and line at infinity
eqConic = aa*x^2 + bb*x*y + cc*y^2 + dd*x + ee*y + ff;
eqLine = vanLine(1)*x + vanLine(2)*y + vanLine(3);

% Solve the system of equations
sys = [eqConic == 0, eqLine == 0];
sol = solve(sys, [x, y], 'IgnoreAnalyticConstraints', true, 'MaxDegree', 4);

% Extract the intersection points
p1 = [double(sol.x(1)); double(sol.y(1)); 1];
p2 = [double(sol.x(2)); double(sol.y(2)); 1];

% Calculate slope and intercept for substitution
alpha = -vanLine(2) / vanLine(1);
beta = -vanLine(3) / vanLine(1);

% Substitute into the conic equation to form a quadratic in y
quad = [aa*alpha^2 + bb*alpha + cc, ... 
        2*aa*alpha*beta + bb*beta + dd*alpha + ee, ... 
        aa*beta^2 + dd*beta + ff]; 

% Solve the quadratic equation
yRoots = roots(quad);
y1 = yRoots(1);
y2 = yRoots(2);
x1 = alpha*y1 + beta;
x2 = alpha*y2 + beta;

% Homogeneous points for the intersections
q1 = [x1; y1; 1];
q2 = [x2; y2; 1];

% Display intersection points
disp([p1 p2]);
disp([q1 q2]);

% Compute the Image of the Dual Conic
imDual = q1*q2' + q2*q1';
imDual = imDual ./ norm(imDual); 

% Transform the conic matrix with the homography
Q = inv(H_affine)' * C * inv(H_affine);
Q = Q ./ Q(3, 3); 

% Convert transformed conic to geometric parameters
parGeoNew = AtoG([Q(1,1), 2*Q(1,2), Q(2,2), 2*Q(1,3), 2*Q(2,3), Q(3,3)]);
center = parGeoNew(1:2); 
axes = parGeoNew(3:4);   
rotAngle = parGeoNew(5); 

% Build the rotation and scaling matrices
rotMat = [cos(rotAngle), -sin(rotAngle); 
          sin(rotAngle),  cos(rotAngle)];
scaleMat = diag([1, axes(1) / axes(2)]);
T = rotMat * scaleMat * rotMat';


% Final transformation matrix
A = [T zeros(2,1); zeros(1,2), 1];
H_ret = A * H_affine;

% Apply the transformation to the image
tform = projective2d(H_ret');
rectified_I = imwarp(I, tform, 'OutputView', ref_expanded);


%% Display the rectified image
figure;
imshow(rectified_I);
title('Metric Rectified Image');


%% Plot the Metric Rectified Image and the Rectified Main Features

% Apply the rectification
rectified_a = H_ret * a; 
rectified_i = H_ret * i;
rectified_h = H_ret * h;
rectified_j = H_ret * j;


% Normalize
rectified_a = rectified_a./ rectified_a(3); 
rectified_i = rectified_i./ rectified_i(3); 
rectified_h = rectified_h./ rectified_h(3); 
rectified_j = rectified_j./ rectified_j(3); 



% Force the ellipse to be a circle with the rectification

C_rect = inv(H_ret)' * C * inv(H_ret); 
C_rect = C_rect ./ C_rect(3, 3); 

% Extract circle parameters from C_rect
par_geo_rectified = AtoG([C_rect(1, 1), 2 * C_rect(1, 2), C_rect(2, 2), ...
                          2 * C_rect(1, 3), 2 * C_rect(2, 3), C_rect(3, 3)]);

cent_rect = par_geo_rectified(1:2); 

rad_rect = sqrt(par_geo_rectified(3)); 


% Circle radius scaled
rad_rect = rad_rect * 27;

% Finally plot the rectified image with the circle and rectified points

figure;
imshow(rectified_I); % Display the rectified image
hold on;

% Plot the circle

alpha = linspace(0, 2 * pi, 100); 

x_circle = cent_rect(1) + rad_rect * cos(alpha);

y_circle = cent_rect(2) + rad_rect * sin(alpha);

plot(x_circle, y_circle, 'y--', 'LineWidth', 2); 


% Plot the transformed points

plot(rectified_a(1), rectified_a(2), 'y*', 'MarkerSize', 7, 'LineWidth', 2); 
text(rectified_a(1) + 50, rectified_a(2) + 50, 'A', 'FontSize', 24, 'Color', 'y');
plot(rectified_h(1), rectified_h(2), 'y*', 'MarkerSize', 7, 'LineWidth', 2); 
text(rectified_h(1) + 50, rectified_h(2) + 50, 'H', 'FontSize', 24, 'Color', 'y');
plot(rectified_i(1), rectified_i(2), 'y*', 'MarkerSize', 7, 'LineWidth', 2); 
text(rectified_i(1) + 50, rectified_i(2) + 50, 'I', 'FontSize', 24, 'Color', 'y');
plot(rectified_j(1), rectified_j(2), 'y*', 'MarkerSize', 7, 'LineWidth', 2); 
text(rectified_j(1) + 50, rectified_j(2) + 50, 'J', 'FontSize', 24, 'Color', 'y');

title('Metric Rectification with Rectified Main Features');
saveas(gcf, 'Metric_Rectification_Image_With_Features.png');

hold off;

% Compute Euclidean distances
distanceij = norm(rectified_i(1:2) - rectified_j(1:2));
distanceai = norm(rectified_a(1:2) - rectified_i(1:2)); 

% Compute the depth as a proportion between the distance on pixels and the
% real distance 
depth = distanceai / distanceij ;

% Display the result
disp(['The depth "m" is (meters): ' , num2str(depth)]);


%% CALIBRATION MATRIX 

% Compute the maximum dimension of the image to define a scaling factor.
IMG_MAX_SIZE = max(size(I)); 

% Scaling matrix to normalize point coordinates.
% Normalization ensures numerical stability by bringing the points into a unit range.
H_scaling = diag([1/IMG_MAX_SIZE, 1/IMG_MAX_SIZE, 1]);

% Normalize the vanishing points and the line at infinity.
v2_norm = H_scaling * v2';
v1_norm = H_scaling * v1';
v3_norm = H_scaling * v3'; 
vanLine_norm = H_scaling.' \ vanLine';

% Compute the Image of the Absolute Conic (IAC) and the intrinsic calibration matrix (K).
% This function uses the normalized points and line to calculate the intrinsic parameters.
IAC = get_IAC(vanLine_norm, v3_norm, v2_norm, v1_norm, H_scaling/H_ret);

% Extract intrinsic parameters from the IAC matrix.
% These include focal lengths (fx, fy), principal point (u0, v0), 
% and alpha (representing the skew or axis distortion).
alfa = sqrt(IAC(1,1));
u0 = -IAC(1,3)/(alfa^2);
v0 = -IAC(2,3);
fy = sqrt(IAC(3,3) - (alfa^2)*(u0^2) - (v0^2));
fx = fy / alfa;

% Construct the intrinsic calibration matrix (K) using the computed parameters.
K_matrix = [fx, 0, u0; 0, fy, v0; 0, 0, 1];

% Denormalize the K matrix.
% This step scales the matrix back to the original image coordinates.
K_matrix = H_scaling \ K_matrix;

% Final extraction of intrinsic parameters from the denormalized K matrix.
fx = K_matrix(1,1);
fy = K_matrix(2,2);
u0 = K_matrix(1,3);
v0 = K_matrix(2,3);
alfa = fx/fy;

% Display the final results.
% Outputs the intrinsic calibration matrix (K) and the intrinsic parameters of the camera.
disp("Intrinsic calibration matrix (K):");
disp(K_matrix);
disp("Intrinsic parameters:");
disp(['fx: ', num2str(fx)]);
disp(['fy: ', num2str(fy)]);
disp(['u0: ', num2str(u0)]);
disp(['v0: ', num2str(v0)]);
disp(['alfa: ', num2str(alfa)]);


%% RECONSTRUCTION OF THE FRONTAL FACADE

% Load the image and display it for selecting corner points.
I = imread('Homework Image.jpg');
figure();
imshow(I);
hold on;

% Get corner points manually from the image.
% User selects the points corresponding to the four corners of the frontal facade.
[x_coords, y_coords] = getpts();

% Define the corner points of the facade in homogeneous coordinates.
PointA = [x_coords(1), y_coords(1), 1]; % Bottom-left corner (A)
PointB = [x_coords(2), y_coords(2), 1]; % Bottom-right corner (B)
PointC = [x_coords(3), y_coords(3), 1]; % Top-right corner (C)
PointD = [x_coords(4), y_coords(4), 1]; % Top-left corner (D)

% Draw lines between the selected points to highlight the facade.
imshow(I);
hold on;
xy = [PointA(1:2); PointB(1:2)];
plot(xy(:,1), xy(:,2), 'LineWidth', 4, 'Color', 'g');
xy = [PointB(1:2); PointC(1:2)];
plot(xy(:,1), xy(:,2), 'LineWidth', 4, 'Color', 'g');
xy = [PointC(1:2); PointD(1:2)];
plot(xy(:,1), xy(:,2), 'LineWidth', 4, 'Color', 'g');
xy = [PointD(1:2); PointA(1:2)];
plot(xy(:,1), xy(:,2), 'LineWidth', 4, 'Color', 'g');

% Mark and label the selected points on the image.
plot(PointA(1), PointA(2), '.r', 'MarkerSize', 12);
text(PointA(1), PointA(2), 'A', 'FontSize', 24, 'Color', 'r');
plot(PointB(1), PointB(2), '.r', 'MarkerSize', 12);
text(PointB(1), PointB(2), 'B', 'FontSize', 24, 'Color', 'r');
plot(PointC(1), PointC(2), '.r', 'MarkerSize', 12);
text(PointC(1), PointC(2), 'C', 'FontSize', 24, 'Color', 'r');
plot(PointD(1), PointD(2), '.r', 'MarkerSize', 12);
text(PointD(1), PointD(2), 'D', 'FontSize', 24, 'Color', 'r');

% Save the figure with highlighted points and lines.
saveas(gcf, 'Frontal_Facade.png');

% Compute the vanishing points and the line at infinity from the facade.
% First vanishing point is determined by the intersection of opposite edges.
line_ab = cross(PointA, PointB); % Line through A and B
line_ab = line_ab / line_ab(3);
line_cd = cross(PointC, PointD); % Line through C and D
line_cd = line_cd / line_cd(3);
VanishingPoint1 = cross(line_ab, line_cd);
VanishingPoint1 = VanishingPoint1 / VanishingPoint1(3);

% Second vanishing point is determined by the intersection of the other opposite edges.
line_bc = cross(PointC, PointB); % Line through B and C
line_bc = line_bc / line_bc(3);
line_ad = cross(PointA, PointD); % Line through A and D
line_ad = line_ad / line_ad(3);
VanishingPoint2 = cross(line_bc, line_ad);
VanishingPoint2 = VanishingPoint2 / VanishingPoint2(3);

% Compute the line at infinity by intersecting the two vanishing points.
inf_line = cross(VanishingPoint1, VanishingPoint2);
inf_line = inf_line / inf_line(3);

% Use the calibration matrix to calculate the Image of the Absolute Conic (IAC).
w = inv(K_matrix * K_matrix');

% Define symbolic variables for solving the equations.
syms 'x' 'y';

% Equation of the Image Absolute Conic (IAC).
eq1 = w(1,1)*x^2 + 2*w(1,2)*x*y + w(2,2)*y^2 + 2*w(1,3)*x + 2*w(2,3)*y + w(3,3);

% Equation of the line at infinity.
eq2 = inf_line(1)*x + inf_line(2)*y + inf_line(3);

% Solve the system of equations to find the circular points.
eqns = [eq1 == 0, eq2 == 0];
sol = solve(eqns, [x, y]);

% Compute the circular points in homogeneous coordinates.
CircularPoint1 = [double(sol.x(1)); double(sol.y(1)); 1];
CircularPoint2 = [double(sol.x(2)); double(sol.y(2)); 1];

% Compute the dual conic image from the circular points.
imDCCP = CircularPoint1 * CircularPoint2.' + CircularPoint2 * CircularPoint1.';
imDCCP = imDCCP ./ norm(imDCCP);

% Perform Singular Value Decomposition (SVD) to compute the rectifying homography.
[U, D, V] = svd(imDCCP);
D(3,3) = 1;
H_vert = inv(U * sqrt(D));

% Apply the rectifying homography to the image.
tform = projective2d(H_vert.');
img = imwarp(I, tform);

% Correct the orientation by flipping the image.
img = flip(img, 1); 
img = flip(img, 2); %

% Transform the corner points of the facade using the computed homography.
[PointA(1), PointA(2)] = transformPointsForward(tform, PointA(1), PointA(2));
[PointB(1), PointB(2)] = transformPointsForward(tform, PointB(1), PointB(2));
[PointC(1), PointC(2)] = transformPointsForward(tform, PointC(1), PointC(2));
[PointD(1), PointD(2)] = transformPointsForward(tform, PointD(1), PointD(2));

% Display the rectified facade and transformed points.
figure();
imshow(img);
hold on;

% Mark and label the transformed points on the image.
plot(PointA(1), PointA(2), '.r', 'MarkerSize', 12);
text(PointA(1), PointA(2), 'A', 'FontSize', 24, 'Color', 'r');
plot(PointB(1), PointB(2), '.r', 'MarkerSize', 12);
text(PointB(1), PointB(2), 'B', 'FontSize', 24, 'Color', 'r');
plot(PointC(1), PointC(2), '.r', 'MarkerSize', 12);
text(PointC(1), PointC(2), 'C', 'FontSize', 24, 'Color', 'r');
plot(PointD(1), PointD(2), '.r', 'MarkerSize', 12);
text(PointD(1), PointD(2), 'D', 'FontSize', 24, 'Color', 'r');

% Compute the height
distanceab = norm(PointA(1:2) - PointB(1:2));
distancead = norm(PointA(1:2) - PointD(1:2)); 

% Compute the height as a proportion between the distance on pixels and the
% real distance 
height = distanceab / distancead ;0

% Display the result
disp(['The height "h" is (meters): ' , num2str(height)]);


% Save the rectified image.
saveas(gcf, 'Reconstruction_Of_Frontal_Facade.png');


%% LOCALIZATION OF THE CAMERA

% Load the image and display it for selecting the base of the shelf.
% The user manually defines four points corresponding to the corners of the shelf's base.
I = imread('Homework Image.jpg');
figure;
imshow(I);
title('Base Selection for the localization of the camera');
hold on;

% Define image points corresponding to the corners of the shelf base.
% These points are manually extracted from the image.
A = [a(1), a(2)]; % Bottom-left corner
B = [i(1), i(2)]; % Top-left corner
D = [h(1), h(2)]; % Top-right corner
C = [j(1), j(2)]; % Bottom-right corner

% Plot the defined points and connect them to visualize the shelf's base in the image.
plot([A(1), B(1), C(1), D(1), A(1)], [A(2), B(2), C(2), D(2), A(2)], 'ro-', 'LineWidth', 2);
text(A(1) + 30, A(2) + 30, 'A', 'Color', 'yellow', 'FontSize', 12);
text(B(1) + 30, B(2) + 30, 'B', 'Color', 'yellow', 'FontSize', 12);
text(C(1) + 30, C(2) + 30, 'C', 'Color', 'yellow', 'FontSize', 12);
text(D(1) + 30, D(2) + 30, 'D', 'Color', 'yellow', 'FontSize', 12);

% Save the figure
saveas(gcf, 'Base Selection for the localization of the camera.png');

% Define the real-world dimensions of the shelf in meters.
% These are the actual dimensions of the shelf's base and height.
LONG_REAL = 1.0; % Real-world length of the shelf
HEIGHT_REAL = Height; % Real-world height, calculated from rectification
DEPTH_REAL = depth; % Real-world depth, also calculated from rectification

% Define the real-world 3D points corresponding to the shelf's base.
% These points are specified in the shelf's local reference frame.
real_points = [0, 0;
               0, DEPTH_REAL;
               LONG_REAL, DEPTH_REAL;
               LONG_REAL, 0;];

% Define the corresponding image points after rectification.
image_points = [A; B; C; D];

% Compute the homography matrix from image points to real-world points.
% The homography relates the 2D points in the image to the 2D points in the real-world plane.
tform = fitgeotrans(real_points, image_points, 'projective');
H_img_to_world = tform.T';

% Decompose the homography matrix to estimate the camera's orientation and position.
% The homography columns represent the scaled rotation and translation vectors.
h1 = H_img_to_world(:, 1); 
h2 = H_img_to_world(:, 2); 
h3 = H_img_to_world(:, 3); 

% Compute the normalization factor (lambda).
% This ensures that the homography columns are properly scaled for further computations.
lambda = 1 / norm(K \ h1);

% Compute the rotation vectors (r1, r2, r3) from the homography and intrinsic matrix.
% The third rotation vector (r3) is computed as the cross product of the first two.
r1 = (K \ h1) * lambda;
r2 = (K \ h2) * lambda;
r3 = cross(r1, r2);

% Construct the rotation matrix (R) from the rotation vectors.
% Ensure that R is a valid rotation matrix by enforcing orthogonality using SVD.
R = [r1, r2, r3];
[U, ~, V] = svd(R);
R = U * V';

% Compute the translation vector (T) from the homography and intrinsic matrix.
T = (K \ (lambda * h3));

% Compute the camera position in the world reference frame.
% This is derived from the negative transpose of the rotation matrix and the translation vector.
cameraPosition = -R' * T;

% Scale the camera position for visualization (optional).
scaledCameraPosition = 100 * cameraPosition;

% Display the computed camera parameters: rotation matrix, translation vector, and position.
disp('Camera Rotation Matrix:');
disp(R);

disp('Camera Translation Vector (World Coordinates):');
disp(T);

disp('Camera Position in World Reference Frame:');
disp(cameraPosition);

disp('Camera Position in World Reference Frame Scaled:');
disp(scaledCameraPosition);


%% COMPUTATION OF THE X, Y COORDINATES OF SEMI-CURVE S

% Load precomputed data 
load('xs_Spoints_coordinates.mat', 'xs'); 
load('ys_Spoints_coordinates.mat', 'ys'); 

% Combine the 2D points into homogeneous coordinates
semiCurve2DPoints = [xs(1:15), ys(1:15), ones(length(xs)-1, 1)]'; 

% Compute the direction of the viewing ray for each point
% Compute the full camera projection matrix M = K * [R | -R * C]
M = K_matrix * [R, -R * cameraPosition];

% Invert the camera matrix M to get the ray direction
% For each point, compute the direction d = M^-1 * u
rayDirections = M \ semiCurve2DPoints;

% Normalize ray directions 
rayDirections = rayDirections ./ vecnorm(rayDirections);

% Compute the intersection with the horizontal plane Z = h/2
 z_plane = height / 2; 

% Initialize arrays for X, Y coordinates
semiCurveXY = zeros(2, size(semiCurve2DPoints, 2));

% Compute the X, Y coordinates of S
for i = 1:size(semiCurve2DPoints, 2)

    % Ray direction for the current point
    d = rayDirections(1:3, i);

    % Compute t such that the ray intersects Z = h/2
    t = (z_plane - cameraPosition(3)) / d(3);

    % Compute the intersection point p = C + t * d
    p = cameraPosition + t * d;

    % Store the X, Y coordinates
    semiCurveXY(:, i) = p(1:2); 

end


%% 3D RECONSTRUCTION OF THE PARALLELEPIPED

% Define the real-world dimensions of the parallelepiped (in meters).
LONG_REAL = 1.0; % Length of the facade
HEIGHT_REAL = height; % Computed height from the rectified facade
DEPTH_REAL = depth; % Computed depth from the euclidean rectification 

% Define the real-world 3D coordinates of the parallelepiped corners.
parallelepiped_corners = [
    LONG_REAL, DEPTH_REAL, 0;  
    0, DEPTH_REAL, 0;  
    0, 0, 0;  
    LONG_REAL, 0, 0;  
    LONG_REAL, DEPTH_REAL, HEIGHT_REAL; 
    0, DEPTH_REAL, HEIGHT_REAL;  
    0, 0, HEIGHT_REAL;  
    LONG_REAL, 0, HEIGHT_REAL;  
];

% Define the edges connecting the corners of the parallelepiped.
% (Bottom face, Top face, Vertical Edges)
edges = [
    1, 2; 2, 3; 3, 4; 4, 1; 
    5, 6; 6, 7; 7, 8; 8, 5; 
    1, 5; 2, 6; 3, 7; 4, 8  
];

% Prepapre the S's coordinates to the 3D Plot by adding the Z-coordinate (constant) to create 3D points
semiCurve3DPoints = [semiCurveXY; z_plane * ones(1, size(semiCurveXY, 2))];

% Plot the 3D reconstruction with the semi-curve S points
figure;
hold on;

% Plot the parallelepiped

%parallelepiped_corners = parallelepiped_corners * 100;

for i = 1:size(edges, 1)
    edge = edges(i, :);
    plot3(parallelepiped_corners(edge, 1), ...
          parallelepiped_corners(edge, 2), ...
          parallelepiped_corners(edge, 3), 'b-', 'LineWidth', 3);
end

% Plot the semi-curve S points
scatter3(semiCurve3DPoints(1, :), semiCurve3DPoints(2, :), semiCurve3DPoints(3, :), ...
         10, 'r', 'filled'); 

% Plot the camera position
plotCamera('Location', cameraPosition, 'Orientation', R, 'Size', 0.02, 'Color', 'red');

% Configure axes
xlabel('X');
ylabel('Y');
zlabel('Z');
grid on;
axis equal;
title('3D Reconstruction with Semi-Curve S');

% Save the figure
saveas(gcf, '3D_Reconstruction_with_SemiCurve.png');
