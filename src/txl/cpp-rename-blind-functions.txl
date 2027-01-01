% NiCad blind renaming - C++ functions
% Based on the NiCad C plugins by Jim Cordy
% Author: Imran Rahman Ifty
% Khulna University, January 2027

% NiCad tag grammar
include "nicad.grm"

% Using C++ grammar
include "cpp.grm"

define potential_clone
    [function_definition]
end define

% Make sure that C++ grammar robustness does not eat NiCad tags
redefine unknown_declaration_or_statement
    [not endsourcetag] ...
end redefine

% Generic blind renaming
include "generic-rename-blind.rul"

% Literal renaming for C++
include "cpp-rename-literals.rul"
