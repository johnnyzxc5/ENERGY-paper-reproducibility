function setup_tutorials()
%SETUP_TUTORIALS Tell MATLAB where the lessons and the stored results are.
%   Type it once, from this folder, before you open a lesson.
root = fileparts(mfilename('fullpath'));
addpath(fullfile(root, 'tutorials'), fullfile(root, 'results', 'reference'));
end
