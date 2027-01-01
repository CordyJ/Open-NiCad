% NiCad function extractor, C++
% Based on the NiCad C function extractor by Jim Cordy
% Author: Imran Rahman Ifty
% Khulna University, January 2027

% Extracts every function definition with a body: free functions, member functions inside and outside
% their class, constructors with their initializers, destructors, operators, templates, function try 
% blocks, member functions of local classes, and functions defined using macros such as TEST (a, b) { }

% NiCad tag grammar
include "nicad.grm"

% Using C++ grammar
include "cpp.grm"

% Ignore BOM headers from Windows
include "bom.grm"

% Redefinitions to collect source coordinates for function definitions as parsed input,
% and to allow for XML markup of function definitions as output

redefine function_definition
	% Input form 
	[srclinenumber] 			% Keep track of starting file and line number
	[function_header]
	[opt function_body_prefix]
	'{ [SPON]			[IN][NL]
	    [compound_statement_body]	[EX]
	    [srclinenumber] 			% Keep track of ending file and line number
	'} 				[NL]
	[repeat function_handler]
    |
	% Output form 
        [not token]                             % disallow output form in input parse
	[opt xml_source_coordinate]
	[function_header]
	[opt function_body_prefix]
	'{ [SPON]			[IN][NL]
	    [compound_statement_body] 	[EX]
	'} 				[NL]
	[repeat function_handler]
	[opt end_xml_source_coordinate]
end redefine

% A function try block ends at the end of its last handler
redefine function_handler
	% Input form 
	'catch '( [exception_declaration] ') 
	'{ [SPON]			[IN][NL]
	    [compound_statement_body]	[EX]
	    [srclinenumber]
	'} 				[NL]
    |
	% Output form 
        [not token]                             % disallow output form in input parse
	[opt xml_source_coordinate]		% always empty, used to force the output form
	'catch '( [exception_declaration] ') 
	'{ [SPON]			[IN][NL]
	    [compound_statement_body]	[EX]
	'} 				[NL]
end redefine

redefine program
	...
    | 	[repeat function_definition]
end redefine


% Main function - extract and mark up function definitions from parsed input program
function main
    replace [program]
	P [program]
    construct Functions [repeat function_definition]
    	_ [^ P] 			% Extract all functions from program
	  [convertFunctionDefinitions] 	% Mark up with XML
    by 
    	Functions [removeHandlerLineNumbers]
	          [removeEmptyStatements]
end function

rule removeHandlerLineNumbers
    replace [function_handler]
	'catch '( Exception [exception_declaration] ') 
	'{ 
	    HandlerBody [compound_statement_body]
	    EndLineNumber [srclinenumber]
	'} 
    construct Empty [opt xml_source_coordinate] 
	% none, to force output form
    by
	Empty
	'catch '( Exception ') 
	'{ 
	    HandlerBody 
	'} 
end rule

rule convertFunctionDefinitions
    import TXLargs [repeat stringlit]
	FileNameString [stringlit]

    % Find each function definition and match its input source coordinates
    replace [function_definition]
	LineNumber [srclinenumber]
	FunctionHeader [function_header]
	Prefix [opt function_body_prefix]
	'{
	    FunctionBody [compound_statement_body]
	    EndLineNumber [srclinenumber]
	'}
	Handlers [repeat function_handler]

    % Convert line numbers to strings for XML
    construct LineNumberString [stringlit]
	_ [quote LineNumber]
    construct LastLineNumber [srclinenumber]
	EndLineNumber [lastHandlerLineNumber Handlers]
    construct EndLineNumberString [stringlit]
	_ [quote LastLineNumber]

    % Output is XML form with attributes indicating input source coordinates
    construct XmlHeader [xml_source_coordinate]
	'<source file=FileNameString startline=LineNumberString endline=EndLineNumberString>
    by
	XmlHeader
	FunctionHeader [unmarkEmbeddedFunctionDefinitions]
	Prefix [unmarkEmbeddedFunctionDefinitions]
	'{
	    FunctionBody [unmarkEmbeddedFunctionDefinitions]
	'}
	Handlers [unmarkEmbeddedFunctionDefinitions]
	'</source>
end rule

function lastHandlerLineNumber Handlers [repeat function_handler]
    construct HandlerEnds [repeat srclinenumber]
	_ [^ Handlers]
    construct Length [number]
	_ [length HandlerEnds]
    deconstruct not Length
	0
    construct Last [repeat srclinenumber]
	HandlerEnds [tail Length]
    deconstruct Last
	LastLineNumber [srclinenumber]
    replace [srclinenumber]
	_ [srclinenumber]
    by
	LastLineNumber
end function

rule unmarkEmbeddedFunctionDefinitions
    replace [function_definition]
	LineNumber [srclinenumber]
	FunctionHeader [function_header]
	Prefix [opt function_body_prefix]
	'{
	    FunctionBody [compound_statement_body]
	    EndLineNumber [srclinenumber]
	'}
	Handlers [repeat function_handler]
    construct Empty [opt xml_source_coordinate] 
	% none, to force output form
    by
	Empty
	FunctionHeader 
	Prefix
	'{
	    FunctionBody
	'}
	Handlers
end rule

rule removeEmptyStatements
    replace [repeat block_item]
	';
	More [repeat block_item]
    by
	More
end rule
