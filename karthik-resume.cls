% Intro Options
\ProvidesClass{karthik-resume}[2025/08/31 CV class]
\NeedsTeXFormat{LaTeX2e}
\DeclareOption{print}{\def\@cv@print{}}
\DeclareOption*{
  \PassOptionsToClass{\CurrentOption}{article}%
}
\ProcessOptions\relax
\LoadClass{article}

% Package Imports
\usepackage[hmargin=1cm, vmargin=0.6cm, bottom=0.2cm]{geometry}
\usepackage[dvipsnames]{xcolor}
\usepackage[hidelinks]{hyperref}
\usepackage{titlesec}
\usepackage[absolute]{textpos}
\usepackage{fontspec,xltxtra,xunicode}
\usepackage{enumitem}

% Color definitions
\definecolor{date}{HTML}{666666}
\definecolor{primary}{HTML}{2b2b2b}
\definecolor{headings}{HTML}{6A6A6A}
\definecolor{subheadings}{HTML}{333333}

% Set main fonts
\defaultfontfeatures{Mapping=tex-text}
\setmainfont[Color=primary]{Helvetica Light}
\setsansfont[Scale=MatchLowercase,Mapping=tex-text]{Helvetica Neue UltraLight}

% Set icon fonts
\newfontfamily\faRegular{Font Awesome 7 Free Regular}
\newfontfamily\fas{Font Awesome 7 Free Solid}
\newfontfamily\fab{Font Awesome 7 Brands Regular}

% Name command
\newcommand{\namesection}[3]{
	\centering{
		\sffamily
		\fontspec{Helvetica Neue Light}\fontsize{30pt}{10cm}\selectfont\addfontfeature{LetterSpace=2.0} #1
		\fontspec{Helvetica Neue UltraLight}\selectfont\addfontfeature{LetterSpace=2.0} #2
	} \\
	\vspace{6pt}
	\centering{ \color{headings}\fontspec{Heiti TC Medium}\fontsize{10pt}{12pt}\selectfont #3}
	\noindent\makebox[\linewidth]{\rule{\paperwidth}{0.4pt}}
	\vspace{-15pt}
}
\titlespacing{\section}{0pt}{0pt}{2pt}

% Headings command
\titleformat{\section}{\color{headings}
\fontspec{Helvetica Light}\normalfont\fontsize{14pt}{24pt}\selectfont \raggedright\uppercase}{} {0em}{}

\newcommand{\iconsection}[2]{
    \par\vspace{12pt}\begingroup
    \raisebox{0.1ex}{\fontsize{12pt}{14pt}\selectfont\color{headings} #1}\hspace{2pt}
    \fontsize{14pt}{24pt}\selectfont\fontspec{Helvetica Light}\normalfont\uppercase{#2}
    \endgroup\par\vspace{8pt}\normalfont\normalsize
}

% Subeadings command
\titleformat{\subsection}{\color{subheadings}
\fontspec{Helvetica}\fontsize{12pt}{12pt}\selectfont\bfseries\uppercase}{}{0em}{}
\titlespacing{\subsection}{0pt}{\parskip}{-\parskip}
\titlespacing{\subsubsection}{0pt}{\parskip}{-\parskip}
\newcommand{\runsubsection}[1]{\color{subheadings}
\fontspec{Helvetica}\fontsize{12pt}{12pt}\selectfont\bfseries\uppercase {#1} \normalfont}

% Summary command
\newcommand{\summary}[1]{\vspace{2pt}\normalfont\selectfont {#1\\} \normalfont\normalsize}
\newcommand{\minisummary}[1]{\vspace{2pt}\normalfont\selectfont {#1\\} \vspace{2pt}\normalfont\normalsize}

% Descriptors command
\newcommand{\descript}[1]{\color{subheadings}\raggedright\normalfont\fontspec{Heiti SC Medium}\fontsize{11pt}{13pt}\selectfont {#1\\} \normalfont}

% Mini command
\newcommand{\mini}[1]{\vspace{2pt}\color{headings}\raggedright\normalfont\fontspec{Heiti TC Medium}\fontsize{9pt}{11pt}\selectfont {#1\\} \normalfont\normalsize}

% Mini command
\newcommand{\link}[1]{\vspace{2pt}\color{headings}\raggedright\selectfont {#1\\} \normalcolor}

% Section seperators command
\newcommand{\sectionsep}[0]{\vspace{8pt}}

% Bullet Lists with fewer gaps command
\newenvironment{tightemize}{\vspace{-\topsep}\begin{itemize}[leftmargin=1em]\itemsep1pt \parskip0pt \parsep0pt}{\end{itemize}\vspace{-\topsep}}

% Footer command
\newcommand{\footer}{
    \par\vfill{\scriptsize\color{gray}Resume Source: \href{https://github.com/karthikax/resume-template}{github.com/karthikax/resume-template}}\hfill{\scriptsize\color{gray}Last updated on \today}
}

% Set icons
\def\phone{		{\fas \symbol{"F095}}}
\def\mail{		{\fas \symbol{"F0E0}}}
\def\location{	{\fas \symbol{"F3C5}}}
\def\github{	{\fab \symbol{"F09B}}}
\def\linkedin{	{\fab \symbol{"F08C}}}
\def\website{	{\fas \symbol{"F0AC}}}
\def\youtube{	{\fab \symbol{"F167}}}
\def\crown{		{\fas \symbol{"F521}}}
\def\brief{		{\fas \symbol{"F0B1}}}
\def\skill{		{\fas \symbol{"F7D9}}}
\def\education{	{\fas \symbol{"F19D}}}
\def\ubuntu{	{\fab \symbol{"F7DF}}}
