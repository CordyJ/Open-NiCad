% NiCad file extractor, C++
% Based on the NiCad C file extractor by Jim Cordy
% Author: Imran Rahman Ifty
% Khulna University, January 2027

% NiCad tag grammar
include "nicad.grm"

% Using C++ grammar
include "cpp.grm"

% Ignore BOM headers from Windows
include "bom.grm"

% Redefinitions to collect source coordinates for source files as parsed input,
% and to allow for XML markup of source files as output

redefine program
	% Input form 
	[srclinenumber] 		% Keep track of starting file and line number
	[translation_unit]
        [srclinenumber] 		% Keep track of ending file and line number
    |
	% Output form 
	[not token]			% disallow output form in input parse
	[opt xml_source_coordinate]
	[translation_unit]
	[opt end_xml_source_coordinate]
end redefine


% Main function - extract and mark up parsed input program
function main
    replace [program]
	P [program]
    by 
    	P [convertProgram]
end function

rule convertProgram
    import TXLargs [repeat stringlit]
	FileNameString [stringlit]

    skipping [program]
    replace [program]
	LineNumber [srclinenumber]
	FileContents [translation_unit]
        EndLineNumber [srclinenumber]

    % Convert line numbers to strings for XML
    construct EndLineNumberString [stringlit]
	_ [quote EndLineNumber] 

    % Output is XML form with attributes indicating input source coordinates
    construct XmlHeader [xml_source_coordinate]
	'<source file=FileNameString startline="1" endline=EndLineNumberString>
    by
	XmlHeader
	FileContents [removeEmptyStatements]
	'</source>
end rule

rule removeEmptyStatements
    replace [repeat block_item]
	';
	More [repeat block_item]
    by
	More
end rule
