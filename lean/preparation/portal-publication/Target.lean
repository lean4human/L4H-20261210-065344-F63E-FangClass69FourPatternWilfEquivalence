import Mathlib.Data.Fintype.Perm

/-- The shaded cells of the four Class 69 mesh patterns, all with underlying pattern 12. -/
def FangClass69Wilf.shadedCells (a : Fin 4) : Finset (ℕ × ℕ) :=
  match a.val with
  | 0 => {(1, 2), (1, 1), (2, 1), (0, 0)}
  | 1 => {(2, 2), (0, 1), (1, 1), (1, 0)}
  | 2 => {(0, 2), (1, 1), (2, 1), (1, 0)}
  | _ => {(1, 2), (0, 1), (1, 1), (2, 0)}

/-- Count selected positions to the left and selected values strictly below the point at r. -/
def FangClass69Wilf.cell {n : ℕ} (σ : Equiv.Perm (Fin n)) (i j r : Fin n) : ℕ × ℕ :=
  ((if i < r then 1 else 0) + (if j < r then 1 else 0),
    (if σ i < σ r then 1 else 0) + (if σ j < σ r then 1 else 0))

/-- An increasing pair is an occurrence when every other point lies outside the shading. -/
def FangClass69Wilf.occursAt {n : ℕ} (a : Fin 4) (σ : Equiv.Perm (Fin n))
    (i j : Fin n) : Prop :=
  i < j ∧ σ i < σ j ∧
    ∀ r, r ≠ i → r ≠ j → FangClass69Wilf.cell σ i j r ∉ FangClass69Wilf.shadedCells a

/-- Count the permutations in S_n with no occurrence of the chosen pattern. -/
noncomputable def FangClass69Wilf.avoiderCount (n : ℕ) (a : Fin 4) : ℕ := by
  classical
  exact (Finset.univ.filter fun σ : Equiv.Perm (Fin n) =>
    ¬ ∃ i j : Fin n, FangClass69Wilf.occursAt a σ i j).card

/-- Fang, Fu, Kitaev, Li, Su and Sun, arXiv:2606.14367v1, Remark 1.5. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (a b : Fin 4),
    FangClass69Wilf.avoiderCount n a = FangClass69Wilf.avoiderCount n b
