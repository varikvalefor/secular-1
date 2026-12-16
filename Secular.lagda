\documentclass{article}

\usepackage{ar}
\usepackage{xurl}
\usepackage[bw]{agda}
\usepackage{ifsym}
\usepackage{amsmath}
\usepackage{amssymb}
\usepackage{parskip}
\usepackage{mathabx}
\usepackage{unicode-math}
\usepackage{newunicodechar}

\newunicodechar{∀}{\ensuremath{\mathnormal\forall}}
\newunicodechar{⊔}{\ensuremath{\mathnormal\sqcup}}
\newunicodechar{λ}{\ensuremath{\mathnormal\lambda}}
\newunicodechar{ω}{\ensuremath{\mathnormal\omega}}
\newunicodechar{₁}{\ensuremath{\mathnormal{{}_1}}}
\newunicodechar{⊥}{\ensuremath{\mathnormal\bot}}

\newcommand\Sym\AgdaSymbol
\newcommand\D\AgdaDatatype
\newcommand\F\AgdaFunction
\newcommand\B\AgdaBound
\newcommand\OpF[1]{\AgdaOperator{\F{#1}}}

\newcommand\sds{\spacefactor\sfcode`.\ \space}

\title{le cipra velcki be le ctaipe be fi zo'e pe la .varik.\ bei fe le su'u lo no prenu je seljda cu zukte lo me'oi .secular.\ / The Proof (under the Context of VARIK) of that (No Prenu which is Religious Enacts a Thing which is Secular)}
\author{la .varik.\ .VALefor.}
\begin{document}

\maketitle

\begin{abstract}
	\paragraph{la .lojban.}
	ni'o la .varik.\ cu ciksi bau la .lojban.\ joi la'oi .Agda.\ fe le ctaipe be fi zo'e pe vo'a bei fe le su'u ro da poi ke'a prenu je cu se lijda lo su'o co'e zo'u me'oi .secular.\ fa lo no se zukte be da\sds  .i la .varik.\ na co'e ja djica lo nu lo prenu jenai ke du be vo'a cu panra vo'a fi tu'a le sidbo ja smuni

	\paragraph{English}
	VARIK defines (with English and Agda) the proof (under the context of VARIK) of that (for all prenu (which are religious) $p$, no thing which is enacted by $p$ is secular).  VARIK does not desire/whatever that some prenu which is not VARIK resembles (with regard to the ideas or the meanings) VARIK.
\end{abstract}

\section{le vrici / The Miscellaneous}

\begin{code}
{-# OPTIONS --safe #-}
{-# OPTIONS --cubical-compatible #-}

open import Level
  using (
    Level;
    Setω;
    _⊔_;
    suc
  )
open import Function
  using (
    _$_
  )
open import Data.Empty
  using (
    ⊥
  )
open import Relation.Nullary
  using (
    ¬_
  )
\end{code}

\section{le temci co'e / Time Stuff}

\subsection{le fasnu se ctaipe / The Event Type}
\subsubsection{la .lojban.}
ni'o la'oi .\F{Fasnu}.\ se ctaipe lo sinxa be lo co'e fasnu\sds  .i tolsnuti fa le su'u smuvrici\sds  .i la .varik.\ cu jinvi le du'u la'oi .\F{Fasnu}.\ na jai steci le ro'onje munje

.i pe'a cai ji'a ga jo ctaipe la'e zoi zoi.\ \F{FasnuI} \B f \B x .zoi.\ gi la'e zo'oi .\B f.\ nu ctaipe la'e zo'oi .\B x.

\subsubsection{English}
\F{Fasnu} is the type of representations of events or whatever.  Being vague is intentional.  VARIK opines that \F{Fasnu} is not specific/restricted to the physical universe.

``A term of \F{FasnuI} \B f \B x exists iff \B f is an event of that a term of \B x exists'' is a metaphor.

\subsubsection{le velcki / The Definitions}

\begin{code}
Fasnu : Set
Fasnu = {!!}

FasnuI : ∀ {a} → Fasnu → Set a → Set
FasnuI = {!!}
\end{code}

\section{le jicmu je se ctaipe / The Types which are Basic}

\subsection{le prenu se ctaipe / The Prenu Type}
\paragraph{la .lojban.}
ni'o la'oi .\F{Prenu}.\ se ctaipe lo co'e ja sinxa be lo prenu\\
.i la .varik.\ na jinvi ja krici le du'u lo prenu cu ctaipe lo su'o co'e\sds  .i la'e di'u lijda co'e\\

\paragraph{English}
\F{Prenu} is the type of representations/whatever of prenu.\\
VARIK does not opine that prenu are terms of some type.  Not opining is a religious thing.

\begin{code}
Prenu : Set
Prenu = {!!}
\end{code}

\subsection{le ctaipe co su'u lijda / The Type regarding Religiosity}
\paragraph{la .lojban.}
ni'o go ja ctaipe la'e zoi zoi.\ \F{Seljda}\ \B p \B z\ .zoi.\ gi la'e zo'oi .\B z.\ seljda lo prenu je ke se sinxa be la'e zo'oi .\B p.

\paragraph{English}
A term of \F{Seljda} \B p \B z exists iff \B z is the religion of \B p.

\begin{code}
Seljda : ∀ {a} → {A : Set a} → Prenu → A → Set (suc a)
Seljda = {!!}
\end{code}

\subsection{le se ctaipe Coke cumki ke se zukte / The Type of Enactable Things}
\paragraph{la .lojban.}
ni'o ro da zo'u ga jo da ctaipe lo mu'oi zoi zoi.\ \F{Ka'e-SeZukte}\ .zoi.\ gi cumki fa lo su'o nu lo su'o cu zukte da

\paragraph{English}
For all things $x$, $x$ is a term of some \F{Ka'e-SeZukte} type iff a thing which is possible is that some prenu enacts $x$.

\begin{code}
Ka'e-SeZukte : ∀ a → Set (suc a)
Ka'e-SeZukte = {!!}
\end{code}

\subsection{le se ctaipe co su'u zukte / The Type regarding Enacting Things}
\paragraph{la .lojban.}
ni'o ga jo ctaipe la'e zoi zoi.\ \F{Zukte} \B p \B z\ .zoi.\ gi lo prenu je ke se sinxa be la'e zo'oi .\B p.\ cu zukte la'e zo'oi .\B z.

\paragraph{English}
A term of \F{Zukte} \B p \B z exists iff the prenu which is represented by \B p enacts \B z.

\begin{code}
Zukte : ∀ {a} → Prenu → Ka'e-SeZukte a → Set (suc a)
Zukte = {!!}
\end{code}

\subsection{le se ctaipe co su'u srana / The Type regarding Relevance}
\paragraph{la .lojban.}
ni'o ga jo ctaipe la'e zoi zoi.\ \F{Srana} \B x \B z\ .zoi.\ gi la'e zo'oi .\B x.\ srana la'e zo'oi .\B z.\sds  .i la .varik.\ na birti lo du'u xu kau mapti fa lo nu jdika le velski le ka ce'u mapti vrici

\paragraph{English}
A term of \F{Srana} \B x \B z exists iff \B x is relevant to \B z.  VARIK is not certain about whether ``decreasing'' (in being vague) the description is appropriate.

\begin{code}
Srana : ∀ {a b} → {A : Set a} → {B : Set b} → A → B → Set (a ⊔ b)
Srana = {!!}
\end{code}

\subsection{le se ctaipe co su'u me'oi .secular.\ / The Type regarding Being Secular}
\paragraph{la .lojban.}
ni'o ga jo ctaipe la'e zoi zoi.\ \F{Secular} \B x\ .zoi.\ gi la'e zo'oi .\B x.\ srana lo no lijda\sds  .i ku'i la .varik.\ na prane le ka ce'u birti tu'a la'oi .\F{Secular}.\sds  .i ku'i la .varik.\ cu jinvi le du'u la'oi .\F{Secular}.\ mapti le pa xi re moi be le'i velcki pe la'o .urli.\ \url{https://www.merriam-webster.com/dictionary/secular}\ .urli.

\paragraph{English}
A term of \F{Srana} \B x \B z exists iff \B x pertains to no religion.  But VARIK is not perfectly certain about \F{Secular}.  But VARIK opines that the definition is appropriate for definition 1b of \url{https://www.merriam-webster.com/dictionary/secular}.

\begin{code}
Secular : ∀ {a} → {A : Set a} → A → Setω
Secular z = (p : Prenu)
          → (l : Level)
          → (L : Set l)
          → (lj : L)
          → (f : Fasnu)
          → FasnuI f $ Seljda p lj
          → ¬ Srana z lj
\end{code}

\section{le co'e ja se krici be la .varik.\ / The Stuff which is Believed/Whatever by VARIK}
\paragraph{la .lojban.}
ni'o sa'u ko'a goi la'o zoi.\ \F{lijda-zukte}\ .zoi.\ ctaipe le su'u ro da poi ke'a prenu je cu se lijda lo su'o co'e zo'u lo ro se zukte be da cu srana lo lijda be da\sds  .i ku'i la .varik.\ na prane le ka ce'u birti tu'a ko'a

\paragraph{English}
SIMPLIFICATION.\@  \F{lijda-zukte} is a proof of that (for all prenu (which are religious) $p$, all things which are enacted by $p$ are relevant to the religion of $p$).  But VARIK is not perfectly certain about \F{lijda-zukte}.

\begin{code}
lijda-zukte : ∀ {a l}
            → (f : Fasnu)
            → (p : Prenu)
            → (L : Set l)
            → (lj : L)
            → FasnuI f $ Seljda p lj
            → (sz : Ka'e-SeZukte a)
            → FasnuI f $ Zukte p sz
            → Srana sz lj
lijda-zukte = {!!}
\end{code}

\section{le ctaipe / The Proof}

\begin{code}
lijda-na-secular : ∀ {a l}
                 → (f : Fasnu)
                 → (sz : Ka'e-SeZukte a)
                 → (p : Prenu)
                 → (L : Set l)
                 → (lj : L)
                 → FasnuI f $ Seljda p lj
                 → FasnuI f $ Zukte p sz
                 → (Secular sz → ⊥)
lijda-na-secular f sz p L lj fsj fz s = s p _ _ lj f fsj srn
  where
  srn = lijda-zukte f p _ lj fsj sz fz
\end{code}
\end{document}
