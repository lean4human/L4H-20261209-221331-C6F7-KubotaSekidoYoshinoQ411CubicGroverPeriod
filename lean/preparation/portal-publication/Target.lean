import Mathlib

open Matrix

/-- Grover time evolution on the directed edges of a simple graph. -/
noncomputable def kubotaSekidoYoshinoGrover {V : Type*} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) [DecidableRel G.Adj] : Matrix G.Dart G.Dart ℂ :=
  fun a b => if b.snd = a.fst then
    2 / (G.degree b.snd : ℂ) - (if a = b.symm then 1 else 0) else 0

/-- The least positive return time of a matrix. -/
def kubotaSekidoYoshinoIsPeriod {n : Type*} [Fintype n] [DecidableEq n]
    (U : Matrix n n ℂ) (τ : ℕ) : Prop :=
  0 < τ ∧ U ^ τ = 1 ∧ ∀ σ, 0 < σ → σ < τ → U ^ σ ≠ 1

/-- The existence question in arXiv:2307.13227v1, Question 4.11. -/
def wishpool_target_prop : Prop :=
  ∃ l : ℕ, Odd l ∧ 3 ∣ l ∧
    ∃ (V : Type) (finiteV : Fintype V) (vertexDecEq : DecidableEq V)
        (G : SimpleGraph V) (adjDecidable : DecidableRel G.Adj),
      letI : Fintype V := finiteV
      letI : DecidableEq V := vertexDecEq
      letI : DecidableRel G.Adj := adjDecidable
      G.Connected ∧ (∀ v, G.degree v = 3) ∧
        kubotaSekidoYoshinoIsPeriod (kubotaSekidoYoshinoGrover G) (2 * l)
