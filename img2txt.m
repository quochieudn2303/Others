function img2txt(input_image_path, output_txt_path)
    % img2txt Converts an RGB image to a text file with format:
    % WIDTH HEIGHT
    % R G B
    % R G B
    % ...
    
    % Check arguments
    if nargin < 2
        error('Usage: img2txt(input_image_path, output_txt_path)');
    end

    % Read the image
    try
        img = imread(input_image_path);
    catch
        error(['Could not read image file: ' input_image_path]);
    end

    [height, width, channels] = size(img);

    if channels ~= 3
        error('Input image must be an RGB image with 3 channels.');
    end

    % Open the output file
    fid = fopen(output_txt_path, 'w');
    if fid == -1
        error(['Could not open output file: ' output_txt_path]);
    end

    % Write dimensions
    fprintf(fid, '%d %d\n', width, height);

    % Prepare data for writing
    % We want row-major order: (1,1), (1,2), ..., (1,W), (2,1), ...
    % MATLAB is column-major, so we transpose the channels first.
    R = img(:,:,1)';
    G = img(:,:,2)';
    B = img(:,:,3)';

    % Combine into a 3xN matrix where N is total pixels
    % fprintf iterates down columns, so we want [R; G; B] for each pixel to be a column.
    % [R(:) G(:) B(:)]' creates a 3xN matrix.
    pixel_data = [R(:), G(:), B(:)]';

    % Write pixel data
    fprintf(fid, '%d %d %d\n', pixel_data);

    % Close the file
    fclose(fid);
    
    fprintf('Successfully converted %s to %s\n', input_image_path, output_txt_path);
end
