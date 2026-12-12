\begin{code}
open import Level
  using (
    Level;
    Setω;
    _⊔_;
    suc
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

\section{le jicmu je se ctaipe / The Types which are Basic}

\begin{code}
Prenu : Set
Prenu = {!!}
\end{code}

\begin{code}
Seljda : ∀ {a} → Prenu → Set a → Set (suc a)
Seljda = {!!}
\end{code}

\begin{code}
Ka'e-SeZukte : ∀ a → Set (suc a)
Ka'e-SeZukte = {!!}
\end{code}

\begin{code}
Zukte : ∀ {a} → Prenu → Ka'e-SeZukte a → Set (suc a)
Zukte = {!!}
\end{code}

\begin{code}
Srana : ∀ {a b} → {A : Set a} → {B : Set b}
      → (x : A)
      → (z : B)
      → Set (a ⊔ b)
Srana = {!!}
\end{code}

\begin{code}
Secular : ∀ {a} → {A : Set a} → A → Setω
Secular z = (p : Prenu)
          → (l : Level)
          → (L : Set l)
          → Seljda p L
          → ¬ Srana z L
\end{code}

\section{le se krici be la .varik.\ / The Stuff which is Believed by VARIK}

\begin{code}
lijda-zukte : ∀ {a l}
            → (p : Prenu)
            → (L : Set l)
            → Seljda p L
            → (sz : Ka'e-SeZukte a)
            → Zukte p sz
            → Srana sz L
lijda-zukte = {!!}
\end{code}

\section{le ctaipe / The Proof}

\begin{code}
lijda-na-secular : ∀ {a l}
                 → (sz : Ka'e-SeZukte a)
                 → (p : Prenu)
                 → (L : Set l)
                 → Seljda p L
                 → Zukte p sz
                 → (Secular sz → ⊥)
lijda-na-secular sz p L sj z s = s p _ L sj sr
  where
  sr = lijda-zukte p L sj sz z
\end{code}
