import Mathlib

def wishpool_target_prop : Prop :=
  let primorial : ℕ → ℕ := fun k =>
    (Finset.range k).prod (Nat.nth Nat.Prime)
  let gapValues : ℕ → Finset ℕ := fun k =>
    let n := primorial k
    let residues :=
      ((Finset.range n).filter (fun a => 0 < a ∧ Nat.Coprime a n)).sort (· ≤ ·)
    let internalGaps := (List.zipWith (fun a b => b - a) residues residues.tail).toFinset
    -- At each positive index the last residue and the next first residue differ by 2.
    insert 2 internalGaps
  ∀ k : ℕ, 1 < k →
    ∀ t : ℕ, 0 < t → Even t → t ≤ (gapValues (k - 1)).sup id → t ∈ gapValues k
