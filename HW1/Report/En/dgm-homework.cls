\NeedsTeXFormat{LaTeX2e}[2021-06-01]
\ProvidesClass{dgm-homework}[2026/10/23 English DGM homework report]

\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax
\LoadClass[a4paper,12pt]{article}

\RequirePackage{iftex}
\ifXeTeX
  \RequirePackage{fontspec}
  \IfFontExistsTF{Times New Roman}{
    \setmainfont{Times New Roman}
  }{
    \IfFontExistsTF{Liberation Serif}{
      \setmainfont{Liberation Serif}
    }{
      \IfFontExistsTF{DejaVu Serif}{
        \setmainfont{DejaVu Serif}
      }{}
    }
  }
  \IfFontExistsTF{Consolas}{
    \setmonofont{Consolas}
  }{
    \IfFontExistsTF{Liberation Mono}{
      \setmonofont{Liberation Mono}
    }{
      \IfFontExistsTF{DejaVu Sans Mono}{
        \setmonofont{DejaVu Sans Mono}
      }{}
    }
  }
\else\ifLuaTeX
  \RequirePackage{fontspec}
\else
  \RequirePackage[utf8]{inputenc}
  \RequirePackage[T1]{fontenc}
  \RequirePackage{lmodern}
\fi\fi

\RequirePackage{microtype}
\RequirePackage[left=23mm,right=23mm,top=23mm,bottom=22mm,
  nohead,footskip=10mm]{geometry}
\RequirePackage{graphicx}
\RequirePackage[table]{xcolor}
\RequirePackage{amsmath,amssymb}
\RequirePackage{array,booktabs}
\RequirePackage{float}
\RequirePackage{listings}
\RequirePackage{keyval}
\RequirePackage{tikz}
\usetikzlibrary{positioning}
\RequirePackage[unicode,hidelinks,bookmarksnumbered]{hyperref}

\definecolor{dgmAccent}{HTML}{4B5563}
\definecolor{dgmMuted}{HTML}{6B7280}
\definecolor{dgmLine}{HTML}{9CA3AF}
\definecolor{dgmLight}{HTML}{F3F4F6}

\setlength{\parindent}{0pt}
\setlength{\parskip}{5pt}
\linespread{1.25}
\setlength{\emergencystretch}{2em}
\setlength{\tabcolsep}{10pt}
\renewcommand{\arraystretch}{1.35}
\setcounter{tocdepth}{3}
\setcounter{secnumdepth}{3}

% Per-homework metadata, configured from main.tex.
\newcommand{\dgm@course}{Deep Generative Models}
\newcommand{\dgm@homework}{1}
\newcommand{\dgm@instructor}{Dr. Mostafa Tavasolipour}
\newcommand{\dgm@student}{Student Name}
\newcommand{\dgm@studentid}{810100000}
\newcommand{\dgm@date}{October 16, 2026}
\newcommand{\dgm@semester}{Fall 2026}

\define@key{dgm}{course}{\renewcommand{\dgm@course}{#1}}
\define@key{dgm}{homework}{\renewcommand{\dgm@homework}{#1}}
\define@key{dgm}{instructor}{\renewcommand{\dgm@instructor}{#1}}
\define@key{dgm}{student}{\renewcommand{\dgm@student}{#1}}
\define@key{dgm}{student-id}{\renewcommand{\dgm@studentid}{#1}}
\define@key{dgm}{submission-date}{\renewcommand{\dgm@date}{#1}}
\define@key{dgm}{semester}{\renewcommand{\dgm@semester}{#1}}
\newcommand{\DGMSetup}[1]{\setkeys{dgm}{#1}}

% Decorative page border matching the original styling
\AddToHook{shipout/background}{%
  \begingroup
  \put(8.5mm,-\dimexpr\paperheight-8.5mm\relax){%
    \color{dgmAccent}\linethickness{0.4pt}%
    \framebox(\dimexpr\paperwidth-17mm\relax,
      \dimexpr\paperheight-17mm\relax){}%
  }%
  \endgroup
}

\pagestyle{plain}

% Section formatting with "Question " prefix for questions
\newcommand{\dgm@prefix@section}{Question\space}
\renewcommand{\@seccntformat}[1]{%
  \ifcsname dgm@prefix@#1\endcsname
    \csname dgm@prefix@#1\endcsname
  \fi
  \csname the#1\endcsname\quad
}
\renewcommand{\section}{\@startsection{section}{1}{\z@}%
  {-2.5ex \@plus -1ex \@minus -.2ex}{1.2ex \@plus .2ex}%
  {\normalfont\Large\bfseries\color{dgmAccent}}}
\renewcommand{\subsection}{\@startsection{subsection}{2}{\z@}%
  {-2ex \@plus -.5ex \@minus -.2ex}{.8ex \@plus .2ex}%
  {\normalfont\large\bfseries\color{dgmAccent}}}
\renewcommand{\subsubsection}{\@startsection{subsubsection}{3}{\z@}%
  {-1.5ex \@plus -.5ex \@minus -.2ex}{.6ex \@plus .2ex}%
  {\normalfont\normalsize\bfseries\color{dgmAccent}}}
\newcommand{\subsubsubsection}{\@startsection{paragraph}{4}{\z@}%
  {-1.2ex \@plus -.4ex \@minus -.2ex}{.5ex \@plus .2ex}%
  {\normalfont\normalsize\bfseries\color{dgmAccent}}}
\newcommand{\question}[1]{\clearpage\section{#1}}

% Title page
\newcommand{\dgm@maketitle}{%
  \hypersetup{pageanchor=false}%
  \begin{titlepage}
    \thispagestyle{empty}
    \begin{center}
      \noindent
      \begin{minipage}[t]{.20\textwidth}
        \vspace{0pt}\centering
        \includegraphics[width=30mm,height=30mm,keepaspectratio]{images/eng-logo.png}
      \end{minipage}\hfill
      \begin{minipage}[t]{.55\textwidth}
        \vspace{0pt}\centering
        {\large\bfseries In the Name of God\par}
        \vspace{8mm}
        {\large\bfseries University of Tehran\par}
        \vspace{3mm}
        {\large\bfseries College of Engineering\par}
      \end{minipage}\hfill
      \begin{minipage}[t]{.20\textwidth}
        \vspace{0pt}\centering
        \includegraphics[width=27mm,height=27mm,keepaspectratio]{images/ut-logo.png}
      \end{minipage}
      \vspace{5mm}
      {\large\bfseries School of Electrical and Computer Engineering\par}
      \vspace{28mm}
      {\color{dgmAccent}\fontsize{26}{34}\selectfont\bfseries
        Course: \dgm@course\par}
      \vspace{7mm}
      {\Large\bfseries Homework Report \dgm@homework\par}
      \vspace{17mm}
      {\large\bfseries Instructor: \dgm@instructor\par}
      \vspace{15mm}
      {\arrayrulecolor{dgmLine}%
        \setlength{\extrarowheight}{3pt}%
        \begin{tabular}{|>{\columncolor{dgmLight}\centering\arraybackslash\bfseries}m{48mm}|
          >{\centering\arraybackslash}m{80mm}|}
          \hline
          Student Name & \dgm@student \\ \hline
          Student ID & \dgm@studentid \\ \hline
          Submission Date & \dgm@date \\ \hline
        \end{tabular}\par}
      \vfill
      {\color{dgmMuted}\dgm@semester\par}
      \vspace{7mm}
    \end{center}
  \end{titlepage}
  \setcounter{page}{1}%
  \hypersetup{pageanchor=true}%
}
\AddToHook{begindocument/end}{\let\maketitle\dgm@maketitle}

% Code listing styling
\lstset{
  basicstyle=\ttfamily\footnotesize\linespread{1}\selectfont,
  keywordstyle=\bfseries\color{dgmAccent},
  commentstyle=\color{dgmMuted},
  stringstyle=\color{dgmAccent},
  backgroundcolor=\color{dgmLight},
  frame=single,rulecolor=\color{dgmLine},
  breaklines=true,columns=fullflexible,keepspaces=true,
  showstringspaces=false,tabsize=4,
  aboveskip=8pt,belowskip=8pt
}
\lst@AddToHook{Init}{\setlength{\parskip}{0pt}}

\AtBeginDocument{%
  \hypersetup{pdftitle={Homework Report — \dgm@course},
    pdfauthor={\dgm@student}}%
}
\let\dgm@bibliography\thebibliography
\renewcommand{\thebibliography}[1]{%
  \clearpage\phantomsection
  \addcontentsline{toc}{section}{\refname}%
  \dgm@bibliography{#1}%
}
\endinput
