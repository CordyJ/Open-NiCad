% NiCad block extractor, C++
% Based on the NiCad C block extractor by Jim Cordy
% Author: Imran Rahman Ifty
% Khulna University, January 2027

% Extracts every { } block: function bodies, nested blocks, handlers, and the bodies of lambdas 

% NiCad tag grammar
include "nicad.grm"

% Using C++ grammar
include "cpp.grm"

% Ignore BOM headers from Windows
include "bom.grm"

% Redefinitions to collect source coordinates for compound statements as parsed input,
% and to allow for XML markup of compound statements as output

redefine compound_statement
	% Input form 
	[srclinenumber] 			% Keep track of starting file and line number
	'{ [SPON] [IN][NL]
	    [compound_statement_body] [EX]
	    [srclinenumber] 			% Keep track of ending file and line number
        '} 
    |
	% Output form 
	[not token]				% disallow input parse of this form
	[opt xml_source_coordinate]
	'{ [SPON] [IN][NL]
	    [compound_statement_body] [EX]
        '} 
	[opt end_xml_source_coordinate]
end redefine

redefine program
	...
    | 	[repeat compound_statement]
end redefine


% Main function - extract and mark up compound statements from parsed input program
function main
    replace [program]
	P [program]
    construct Compounds [repeat compound_statement]
    	_ [^ P] 	% Extract all compound statements from program
	  [convertCompoundStatements]
    by 
    	Compounds [removeEmptyStatements]
end function

rule convertCompoundStatements
    import TXLargs [repeat stringlit]
	FileNameString [stringlit]

    % Find each compound statement and match its input source coordinates
    skipping [compound_statement]
    replace [compound_statement]
	LineNumber [srclinenumber]
	'{ 
	    CompoundBody [compound_statement_body] 
	    EndLineNumber [srclinenumber]
	'} 

    % Convert line numbers to strings for XML
    construct LineNumberString [stringlit]
	_ [quote LineNumber]
    construct EndLineNumberString [stringlit]
	_ [quote EndLineNumber]

    % Output is XML form with attributes indicating input source coordinates
    construct XmlHeader [xml_source_coordinate]
	'<source file=FileNameString startline=LineNumberString endline=EndLineNumberString>
    by
	XmlHeader
	'{ 
	    CompoundBody [unmarkEmbeddedCompoundStatements] 
	'}
	'</source>
end rule

rule unmarkEmbeddedCompoundStatements
    replace [compound_statement]
	LineNumber [srclinenumber]
	'{ 
	    CompoundBody [compound_statement_body] 
	    EndLineNumber [srclinenumber]
	'} 
    construct Empty [opt xml_source_coordinate] 
	% none, to force output form
    by
	Empty
	'{
	    CompoundBody 
	'}
end rule

rule removeEmptyStatements
    replace [repeat block_item]
	';
	More [repeat block_item]
    by
	More
end rule
