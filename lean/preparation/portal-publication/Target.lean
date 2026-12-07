import Mathlib

def wishpool_target_prop : Prop := (
∀ (V : Type) [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) [DecidableRel G.Adj],
  (∀ v : V, G.degree v ≤ 3) →
  ((∃ (v : V) (w : G.Walk v v), w.IsCycle ∧ w.length = 5) ∧
    (∀ (v : V) (w : G.Walk v v), w.IsCycle → Odd w.length → 5 ≤ w.length)) →
  ∃ L R : Set V, Disjoint L R ∧ L ∪ R = Set.univ ∧ G.IsIndepSet L ∧
    (∀ C : (G.induce R).ConnectedComponent, Nat.card C.supp ≤ 3)
)
