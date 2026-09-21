function AutomaticExtraction(imagePath)
%% Function Used to Extract Automatically the main geometrical features

    
    %% PRE-PROCESSING
    img = imread(imagePath);

    img = imcrop(img, [280, 220, 1150, 570]);
    
    % Convert to grayscale if the image is in color
    if size(img, 3) == 3
        grayImg = rgb2gray(img);
    else
        grayImg = img;
    end
    
    % Adjust the contrast and then apply the gaussian filter

    grayImg = adapthisteq(grayImg);

    grayImg = imgaussfilt(grayImg, 2);



    %% EDGE DETECTION WITH CANNY METHOD
    edges = edge(grayImg, 'canny', [0.03, 0.04]);

    % Display edges
    figure;
    imshow(edges);
    title('Edge Detection');

    hold off;


    %% LINES DETECTION WITH HOUGH TRANSFORM
    [H, T, R] = hough(edges);
    peaks = houghpeaks(H, 20, 'threshold', ceil(0.1 * max(H(:))), 'NHoodSize', [15, 15]);
    lines = houghlines(edges, T, R, peaks, 'FillGap', 5, 'MinLength', 5);


    % Display lines on the image
    figure;
    imshow(grayImg);
    title('Detected Lines');
    hold on;
    for k = 1:length(lines)
        xy = [lines(k).point1; lines(k).point2];
        plot(xy(:, 1), xy(:, 2), 'LineWidth', 2, 'Color', 'green');

        % Plot beginnings and ends of lines
        plot(xy(1, 1), xy(1, 2), 'x', 'LineWidth', 2, 'Color', 'yellow');
        plot(xy(2, 1), xy(2, 2), 'x', 'LineWidth', 2, 'Color', 'red');
    end
    hold off;


    %% DETECT CORNER POINTS USING HARRIS METHOD AND MINIMUM EIGENVALUE CORNER DETECTION METHOD
    %corners = detectHarrisFeatures(grayImg, 'MinQuality', 0.02, 'FilterSize', 7);
    corners = detectMinEigenFeatures(grayImg, 'MinQuality', 0.01);


    % Display corner points
    figure;
    imshow(grayImg);
    title('Detected Corner Points');
    hold on;
    plot(corners.selectStrongest(1500)); % Display 1500 strongest corner points
    hold off;
end
