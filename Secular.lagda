\documentclass{article}

\usepackage{ar}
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

\newcommand\Sym\AgdaSymbol
\newcommand\D\AgdaDatatype
\newcommand\F\AgdaFunction
\newcommand\B\AgdaBound
\newcommand\OpF[1]{\AgdaOperator{\F{#1}}}

\newcommand\sds{\spacefactor\sfcode`.\ \space}

\title{le cipra velcki be le ctaipe be fi zo'e pe la .varik. bei fe le su'u lo no prenu je seljda cu zukte lo me'oi .secular.\ / The Proof (under the Context of VARIK) of that (No Prenu which is Religious Enacts a Thing which is Secular)}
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
open import Data.Product
  using (
    _×_;
    _,_;
    Σ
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

\begin{code}
Fasnu : Set
Fasnu = {!!}

FasnuI : ∀ {a} → Fasnu → Set a → Set
FasnuI = {!!}
\end{code}

\subsection{le lidne se ctaipe / The Types regarding Preceding}
\paragraph{la .lojban.}
ni'o ga jo ctaipe la'e zoi zoi.\ \F{Lidne} \B x \B z .zoi.\ gi la'e zo'oi .\B x.\ lidne la'e zo'oi .\B z.

\paragraph{English}
A term of \F{Lidne} \B x \B z exists iff \B x precedes \B z.

\begin{code}
Lidne : Fasnu → Fasnu → Set
Lidne = {!!}
\end{code}

\subsection{le jai filri'a be zo'e je tu'a lo fancu / Things which Facilitate that (Functions are Used) and Whatnot}
\paragraph{la .lojban.}
ni'o la .varik.\ cu jinvi le du'u banzuka fa le velcki be le se ctaipe fi lo nu jimpe fi le fancu

\paragraph{English}
VARIK opines that the definitions of the types are sufficient for understanding about the functions.

\begin{code}
Fasnu× : ∀ {a b} → {A : Set a} → {B : Set b}
       → {f : Fasnu}
       → FasnuI f A
       → FasnuI f B
       → FasnuI f $ A × B
Fasnu× = {!!}

Fasnu-¬ : ∀ {a} → {A : Set a}
        → {f : Fasnu}
        → FasnuI f A
        → ¬ FasnuI f (¬ A)
Fasnu-¬ = {!!}

Fasnu-Imp : ∀ {a b} → {A : Set a} → {B : Set b}
          → {f : Fasnu}
          → (A → B)
          → FasnuI f A
          → FasnuI f B
Fasnu-Imp = {!!}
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
ni'o go ja ctaipe la'e zoi zoi.\ \F{Seljda}\ \B z \B p\ .zoi.\ gi la'e zo'oi .\B z.\ seljda lo prenu je ke se sinxa be la'e zo'oi .\B p.

\paragraph{English}
A term of \F{Seljda} \B z \B p exists iff \B z is the religion of \B p.

\begin{code}
Seljda : ∀ {a} → Prenu → Set a → Set (suc a)
Seljda = {!!}
\end{code}

\subsection{le se ctaipe Coke cumki ke se zukte / The Type of Enactable Things}
\paragraph{la .lojban.}
ni'o ro da zo'u ga jo da ctaipe la'e zoi zoi.\ \F{Ka'e-SeZukte}\ .zoi.\ gi cumki fa lo su'o nu lo su'o cu zukte da

\paragraph{English}
For all things $x$, $x$ is a term of \F{Ka'e-SeZukte} iff a thing which is possible is that some prenu enacts $x$.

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
Srana : ∀ {a b} → {A : Set a} → {B : Set b}
      → (x : A)
      → (z : B)
      → Set (a ⊔ b)
Srana = {!!}
\end{code}

\subsection{le se ctaipe co su'u me'oi .secular.\ / The Type regarding Being Secular}
\paragraph{la .lojban.}
ni'o ga jo ctaipe la'e zoi zoi.\ \F{Secular} \B x\ .zoi.\ gi la'e zo'oi .\B x.\ srana lo no lijda

\paragraph{English}
A term of \F{Srana} \B x \B z exists iff \B x pertains to no religion.

\begin{code}
Secular : ∀ {a} → {A : Set a} → A → Setω
Secular z = (p : Prenu)
          → (l : Level)
          → (L : Set l)
          → Σ Fasnu (λ f → FasnuI f $ Seljda p L)
          → ¬ Srana z L
\end{code}

\section{le co'e ja se krici be la .varik.\ / The Stuff which is Believed/Whatever by VARIK}
\paragraph{la .lojban.}
ni'o sa'u la'o zoi.\ \F{lijda-zukte}\ .zoi.\ ctaipe le su'u ro da poi ke'a prenu je cu se lijda lo su'o co'e zo'u lo ro se zukte be da cu srana lo lijda be da

\paragraph{English}
SIMPLIFICATION.\@  \F{lijda-zukte} is a proof of that (for all prenu (which are religious) $p$, all things which are enacted by $p$ are relevant to the religion of $p$).

\begin{code}
lijda-zukte : ∀ {a l}
            → (f : Fasnu)
            → (p : Prenu)
            → (L : Set l)
            → FasnuI f $ Seljda p L
            → (sz : Ka'e-SeZukte a)
            → FasnuI f $ Zukte p sz
            → Srana sz L
lijda-zukte = {!!}
\end{code}

\section{le ctaipe / The Proof}

\begin{code}
lijda-na-secular : ∀ {a l}
                 → (f : Fasnu)
                 → (sz : Ka'e-SeZukte a)
                 → (p : Prenu)
                 → (L : Set l)
                 → FasnuI f $ Seljda p L
                 → FasnuI f $ Zukte p sz
                 → (Secular sz → ⊥)
lijda-na-secular f sz p L fsj fz s = s p _ L (f , fsj) lz
  where
  lz = lijda-zukte f p L fsj sz fz
\end{code}
\end{document}
