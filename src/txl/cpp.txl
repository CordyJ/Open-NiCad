% Null transform - format output according to C++ grammar
% Author: Imran Rahman Ifty
% Khulna University, January 2027
include "cpp.grm"

% Ignore byte order marks on source files
include "bom.grm"

function main
    match [program]
        _ [program]
end function
