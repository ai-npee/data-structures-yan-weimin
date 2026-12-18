% !TEX program = xelatex
% Data structures, 2nd edition. Evidence-based design parameters live in ds-style.cfg.
\NeedsTeXFormat{LaTeX2e}[2020/10/01]
\ProvidesClass{dsbook}[2026/12/18 v0.1 Semantic source class]
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{ctexbook}}\ProcessOptions\relax
\LoadClass[UTF8,fontset=fandol,scheme=chinese,zihao=-4,twoside,openany]{ctexbook}
\RequirePackage{xparse,geometry,amsmath,amssymb,tabularx,booktabs,array,graphicx,tikz,enumitem,fancyvrb,fancyhdr}
\RequirePackage[unicode,hidelinks,bookmarksnumbered]{hyperref}
\RequirePackage{bookmark}
\RequirePackage{dsvector,dsannotatedcode}
\newcounter{dsalgorithm}[chapter]
\newcounter{dsexample}[chapter]
\renewcommand{\thedsalgorithm}{\thechapter.\arabic{dsalgorithm}}
\renewcommand{\thedsexample}{\thechapter.\arabic{dsexample}}
\providecommand{\theHdsalgorithm}{\theHchapter.\arabic{dsalgorithm}}
\providecommand{\theHdsexample}{\theHchapter.\arabic{dsexample}}
% Presentation hooks may change after style-proof review; page modules never call them.
\newcommand{\dsalgorithmhead}[1]{\textbf{算法\thedsalgorithm\quad #1}}
\newcommand{\dsexamplehead}{\textbf{例\thedsexample}\quad}
\newenvironment{dsalgorithm}[2]{\par\addvspace{.6\baselineskip}\refstepcounter{dsalgorithm}\label{#2}\noindent\dsalgorithmhead{#1}\par\nobreak\smallskip}{\par\addvspace{.3\baselineskip}}
\newenvironment{dsexample}[1]{\par\addvspace{.4\baselineskip}\refstepcounter{dsexample}\label{#1}\noindent\dsexamplehead\ignorespaces}{\par}
\DefineVerbatimEnvironment{dscode}{Verbatim}{fontsize=\small,tabsize=4,xleftmargin=2em}
% The printed ADT specifications may contain actual math amid literal syntax.
\newcommand\dsElement[1]{\ensuremath{\in}}
\DefineVerbatimEnvironment{dsadtcode}{Verbatim}{fontsize=\small,tabsize=4,xleftmargin=2em,commandchars=!\[\]}
% Nonfloating blocks deliberately retain source placement and proper counter ownership.
\NewDocumentEnvironment{dsfigure}{m m +b}{\par\begin{center}\begin{minipage}{\linewidth}\centering #3\par\refstepcounter{figure}\label{#2}\small\figurename\thefigure\quad #1\end{minipage}\end{center}}{}
\NewDocumentEnvironment{dstable}{m m +b}{\par\begin{center}\begin{minipage}{\linewidth}\centering\refstepcounter{table}\label{#2}\small\tablename\thetable\quad #1\par\smallskip #3\end{minipage}\end{center}}{}
\newenvironment{dssteps}{\begin{enumerate}[label=（\arabic*）,leftmargin=3em,labelsep=.15em,itemsep=0pt,topsep=.2em]}{\end{enumerate}}
\newenvironment{dsdefinition}[1]{\par\noindent\textbf{#1}\quad\ignorespaces}{\par}
\NewDocumentEnvironment{dsitems}{}{\begin{itemize}[nosep]}{\end{itemize}}
\InputIfFileExists{ds-style.cfg}{}{}
\endinput
