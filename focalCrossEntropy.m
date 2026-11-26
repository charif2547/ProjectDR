function loss = focalCrossEntropy(Y, T, varargin)
%FOCALCROSSENTROPY Computes focal loss for classification.
%   loss = focalCrossEntropy(Y, T, 'ClassificationMode', "single-label", 'Gamma', 2)
%   - Y: predicted scores (dlarray)
%   - T: target labels (dlarray)
%   Optional Name-Value:
%   - ClassificationMode: "single-label" or "multi-label" (default: single-label)
%   - Gamma: focusing parameter (default: 2)

% Parse inputs
p = inputParser;
addParameter(p, "ClassificationMode", "single-label");
addParameter(p, "Gamma", 2);
parse(p, varargin{:});
mode = p.Results.ClassificationMode;
gamma = p.Results.Gamma;

% ✅ ทำงานกับ dlarray โดยตรง (ไม่ใช้ extractdata)
Y = clamp(Y, eps, 1 - eps);  % Clamp predictions for numerical stability

switch mode
    case "single-label"
        % T is one-hot encoded: size CxB (class x batch)
        pt = sum(T .* Y, 1);  
        loss = -mean((1 - pt).^gamma .* log(pt));

    case "multi-label"
        % Multi-label: same size Y and T
        loss = -mean(T .* ((1 - Y).^gamma .* log(Y)) + ...
                     (1 - T) .* (Y.^gamma .* log(1 - Y)), 'all');

    otherwise
        error("Unsupported ClassificationMode: " + mode);
end

% ✅ Ensure scalar dlarray for gradient calculation
loss = dlarray(loss);

end

% Helper function for clamping (works with dlarray)
function X = clamp(X, lower, upper)
    X = max(min(X, upper), lower);
end
