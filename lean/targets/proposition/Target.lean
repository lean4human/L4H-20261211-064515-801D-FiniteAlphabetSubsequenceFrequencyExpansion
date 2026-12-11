import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (m r k : ℕ), (hm : 2 ≤ m) → 2 ≤ r → 0 < k →
    ∀ (runLetter : Fin r → Fin m) (runLength : Fin r → ℕ),
      (∀ i, 0 < runLength i) →
      (∀ i j : Fin r, j.val = i.val + 1 → runLetter i ≠ runLetter j) →
      let p : List (Fin m) :=
        (List.ofFn (fun i => List.replicate (runLength i) (runLetter i))).flatten
      let countWords : ℕ → ℕ := fun n =>
        (Finset.univ.filter (fun w : Fin n → Fin m =>
          ((List.ofFn w).sublistsLen p.length).count p = k)).card
      let degreeBound := p.length - r + 1
      let first : Fin (m - 1) := ⟨0, by omega⟩
      ∃ (q : Fin (m - 1) → Polynomial ℝ) (N : ℕ),
        (∀ n : ℕ, N ≤ n →
          (countWords n : ℝ) =
            Finset.sum Finset.univ (fun i : Fin (m - 1) =>
              (q i).eval (n : ℝ) * (↑(m - (i.val + 1)) : ℝ) ^ n)) ∧
        (q first).degree ≤ (degreeBound : WithBot ℕ) ∧
        (((∃ i : Fin r, runLength i = 1) ∨
          (∃ (i : Fin r) (s : ℕ),
            (i.val = 0 ∨ i.val + 1 = r) ∧ 2 ≤ runLength i ∧
              Nat.choose (runLength i + s) (runLength i) = k)) →
          (q first).degree = (degreeBound : WithBot ℕ))
