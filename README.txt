NiCad Clone Detection System – Version 8.0 with C++ Support

Original NiCad Version: 8.0 (April 2024)

Original Development:
Software Technology Laboratory, Queen's University

Original Copyright:
Copyright 2011–2024, J.R. Cordy & C.K. Roy

C++ Language Support and Integration:
Imran Rahman Ifty
Khulna University

Copyright 2027, Imran Rahman Ifty (original C++ grammar contributions and modifications).

Overview

NiCad is a near-miss source code clone detection system developed by James R. Cordy and Chanchal K. Roy.

This distribution extends the original NiCad 8.0 clone detection system by introducing C++ language support through the development and integration of a C++ TXL grammar and associated plugins.

The original NiCad distribution contains all the parsers and tools necessary to install and run the NiCad near-miss clone detection system.

This extended version aims to support C++ source code analysis while retaining the original NiCad clone detection framework and functionality.

NiCad should compile and run correctly on Linux, macOS, Cygwin, and MSYS2 (MinGW) systems.

C++ Language Support

C++ language support has been added to NiCad through a C++ grammar in the txl directory.

The C++ grammar and associated modifications were developed and integrated by:

Imran Rahman Ifty
Khulna University

This extension uses the TXL-based plugin architecture of NiCad to introduce C++ source code analysis.

The C++ extension is intended to support clone detection at different granularities:

Files
Functions
Blocks

Supported C++ source file extensions depend on the grammar and extraction plugin configuration.

Installing and Running NiCad

NiCad can be installed on Ubuntu, macOS, Cygwin, MinGW, and other Unix-like systems with a GCC compiler and an OpenTxl distribution.

1. Install OpenTxl

NiCad 8.0 requires OpenTxl 11 or later to be installed on your system.

OpenTxl can be downloaded from:

https://github.com/CordyJ/OpenTxl/releases

Install OpenTxl 11 or later before proceeding.

2. Compile NiCad

NiCad optimizes execution by using precompiled TXL programs.

Run the following command in the NiCad installation directory:

bash
make


This compiles all NiCad tools and TXL plugins before using NiCad.

3. Installation-Free Option

NiCad requires no further installation for personal use.

If you are not planning to install NiCad globally for everyone on your system and just want to use it yourself in this directory, you can stop here and proceed to testing NiCad.

4. Optional System Installation

To install NiCad permanently for everyone on the computer, for example, if you have a research group working on the same compute server, use:

bash
sudo ./InstallNicad.sh

Using NiCad
1. Change Directory

In a command-line window, change the directory to any writable directory where you intend to run NiCad.

If you are using the installation-free option and running NiCad in place, change to the NiCad directory:

bash
cd nicad

2. Run NiCad

To analyze a software system or application, locate the root source directory of the system and run the NiCad command, specifying the analysis granularity and programming language.

For example, using the installation-free option:

bash
./bin/nicad functions java examples/JHotDraw default-report


Or, if NiCad has been installed system-wide:

bash
nicad functions java examples/JHotDraw default-report


NiCad supports three analysis granularities:

files
functions
blocks
Supported Programming Languages

The original NiCad 8.0 distribution includes plugins to handle systems with source files written in the following languages:

Language	File Extension
C	.c
C#	.cs
Java	.java
Python	.py
PHP	.php
Ruby	.rb
WSDL	.wsdl
ATL	.atl
Additional C++ Language Support

This extended distribution introduces C++ language support through a newly developed and integrated TXL grammar.

Language	Support
C++	Additional TXL grammar and associated plugins

C++ support has been added as an extension to the original NiCad 8.0 distribution.

To run clone detection on a C++ software system, use the language identifier configured by the C++ plugin.

For example, assuming the configured language identifier is cpp:

bash
./bin/nicad functions cpp systems/MyCppProject default-report


The cpp identifier is an example and must match the actual naming convention of the installed C++ plugins.

3. NiCad Output

Output from NiCad can be found in the ./nicadclones subdirectory of the directory where the NiCad command is executed.

For example, results from the following command:

bash
./bin/nicad functions java examples/JHotDraw default-report


Can be found in:

text
./nicadclones/JHotDraw/


The results are stored in the system or application's clone results directory.

For example:

text
./nicadclones/JHotDraw/JHotDraw_functions--blind-clones


NiCad results are reported in three ways:

Clone pairs in XML-like format.
Clone classes (clusters) in XML-like format, both with and without original source code.
Browsable HTML pages with clone classes and original source code for each clone.

For the example above, the following results files will be created in the system or application's clone results directory.

Clone pairs in XML-like format:

text
JHotDraw_functions-blind-clones-0.30.xml


Clone classes (clusters) in XML-like format:

text
JHotDraw_functions-blind-clones-0.30-classes.xml


If reports are specified in the configuration, as in default-report, the following additional results files will be created.

Clone classes with original source code in XML-like format:

text
JHotDraw_functions-blind-clones-0.30-classes-withsource.xml


HTML web-page report:

text
JHotDraw_functions-blind-clones-0.30-classes-withsource.html


The HTML web-page report can be opened and viewed in any standard web browser.

4. Near-Miss Difference Threshold

The 0.30 value in the results filename indicates the near-miss difference threshold used in the clone detection run.

Examples:

Threshold	Meaning
0.00	Exact clones
0.10	At most 10% different pretty-printed lines
0.20	At most 20% different pretty-printed lines
0.30	At most 30% different pretty-printed lines

The default near-miss threshold is 0.30.

Clone Detection Configurations

NiCad supports a wide range of customized clone detection options, including:

Renaming
Filtering
Abstraction
Custom normalization before comparison

These options are configured through configuration files stored in the ./config subdirectory of the NiCad installation directory.

To use a configuration, run NiCad with the configuration name as the last command-line parameter.

For example, to use the consistent renaming configuration with HTML web-page reporting:

bash
./bin/nicad functions java systems/JHotDraw rename-consistent-report


Or, if NiCad is installed system-wide:

bash
nicad functions java systems/JHotDraw rename-consistent-report


When using different configurations, transformations are applied and results are reported in different result directories.

For example:

text
JHotDraw_functions-clones
JHotDraw_functions-blind-clones
JHotDraw_functions-consistent-clones
JHotDraw_functions-blind-abstract-clones


The default configurations (default and default-report) specify blind renaming with a near-miss threshold of 0.30, to aggressively find Type 3-2 clones.

Re-running NiCad

To re-run NiCad on a system with a different configuration, simply run the NiCad command on the system again.

For example:

bash
./bin/nicad functions java systems/JHotDraw type2-report


Or, if NiCad is installed system-wide:

bash
nicad functions java systems/JHotDraw type2-report


NiCad optimizes subsequent executions to avoid re-running extraction for the same granularity, so subsequent runs on the same system will be significantly faster.

Cleaning Previous Results

To remove all clone detection results and intermediate files associated with a particular system, run:

bash
./bin/nicadclean JHotDraw


Or, if NiCad is installed system-wide:

bash
nicadclean JHotDraw


To remove all results and intermediate files from all previous NiCad runs, use:

bash
./bin/nicadclean


Or:

bash
nicadclean

NiCadCross

NiCadCross is the NiCad cross-clone detector.

It performs cross-system clone detection. Given two systems, s1 and s2, it reports only clones of fragments of s1 that also occur in s2.

This is useful for:

Incremental clone detection between new and previous software versions.
Detecting clones between two different software systems.
Identifying duplicated code across software projects.

NiCadCross is run in much the same way as NiCad, but requires a second system source directory on the command line.

For example:

bash
./bin/nicadcross functions java systems/JHotDraw54b1 systems/JHotDraw76a2 default-report


Results are stored in the first system's cross-clone results directory.

For example:

text
./nicadclones/JHotDraw541/JHotDraw541_functions-blind-crossclones

Maintenance and Extension of NiCad

Maintaining or adding NiCad TXL plugins is straightforward.

New programs can be created with appropriate names by following the examples in the ./txl subdirectory of the NiCad installation directory.

NiCad automatically allows new plugins to be used as normalizations or languages when they follow its plugin naming conventions.

C++ Grammar Development and Integration

C++ language support has been added to the original NiCad 8.0 distribution through the development and integration of a C++ TXL grammar.

The C++ grammar and associated modifications are located in the txl directory.

C++ Grammar Developer and Contributor:

Imran Rahman Ifty
Khulna University

The contribution extends the original NiCad language plugin architecture to support C++ source code analysis.

The original NiCad implementation and its existing language plugins retain their original authorship and copyright.

Recompiling NiCad Clone Comparison Tools

If you plan to change, maintain, or recompile the NiCad clone comparison tools themselves, you will require Turing+ 6.2 or later to be installed on your system.

See the ./src/tools subdirectory of the NiCad source distribution for details.

Turing+ can be downloaded from:

https://github.com/CordyJ/TuringPlus/releases

Credits and Copyright
Original NiCad Development

NiCad was developed by:

James R. Cordy
Chanchal K. Roy

Software Technology Laboratory, Queen's University.

Copyright 2011–2024, J.R. Cordy & C.K. Roy.

C++ Language Support and Contribution

C++ grammar development, modifications, and integration:

Imran Rahman Ifty
Khulna University

Copyright 2027, Imran Rahman Ifty, for original C++ grammar contributions and modifications.

Acknowledgments

This distribution is an extended version of the original NiCad 8.0 near-miss clone detection system.

The C++ language support is an additional contribution developed and integrated into the NiCad TXL plugin architecture.

All original NiCad components retain their respective authorship and copyright notices.

The C++ extension should not be interpreted as an official release or endorsement by the original NiCad developers.

Users should refer to the original NiCad distribution's applicable license and copyright conditions for redistribution and modification requirements.

Original NiCad Version: 8.0 (April 2024)
Extension: C++ Language Support
Extension Year: 2027
Contributor: Imran Rahman Ifty
Institution: Khulna University

Original NiCad Copyright: 2011–2024, J.R. Cordy & C.K. Roy
C++ Contributions Copyright: 2027, Imran Rahman Ifty
