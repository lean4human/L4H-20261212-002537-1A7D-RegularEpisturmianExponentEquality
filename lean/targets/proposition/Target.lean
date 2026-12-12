import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (b d : ℕ) (word : ℕ → Fin b) (cycle : ℕ → Fin b)
    (runs : ℕ → ℕ) (directive : ℕ → Fin b) (central : ℕ → List (Fin b)),
  let runStart : ℕ → ℕ := fun k => Finset.sum (Finset.range k) runs
  let shortestPalindrome : List (Fin b) → List (Fin b) → Prop :=
    fun prefixWord palindrome =>
      palindrome.reverse = palindrome ∧
      (∃ suffixWord : List (Fin b), palindrome = prefixWord ++ suffixWord) ∧
      (∀ otherSuffix : List (Fin b),
        (prefixWord ++ otherSuffix).reverse = prefixWord ++ otherSuffix →
        palindrome.length ≤ (prefixWord ++ otherSuffix).length)
  let fractionalValue : ℝ :=
    tsum (fun n : ℕ => ((word n).val : ℝ) / (b : ℝ) ^ (n + 1))
  let irrationalityExponent : EReal :=
    sSup {value : EReal | ∃ rho : ℝ, value = (rho : EReal) ∧
      Set.Infinite {r : ℚ |
        abs (fractionalValue - (r : ℝ)) < 1 / Real.rpow (r.den : ℝ) rho}}
  let diophantineExponent : EReal :=
    sSup {value : EReal | ∃ rho : ℝ, value = (rho : EReal) ∧
      (∀ threshold : ℕ, ∃ u v m : ℕ,
        threshold ≤ m ∧ 0 < v ∧ u + v ≤ m ∧
        (∀ j : ℕ, u + j + v < m → word (u + j + v) = word (u + j)) ∧
        rho ≤ (m : ℝ) / ((u + v : ℕ) : ℝ))}
  2 ≤ b →
  2 ≤ d →
  d ≤ b →
  (∀ k : ℕ, cycle (k + d) = cycle k) →
  (∀ i j : ℕ, i < d → j < d → cycle i = cycle j → i = j) →
  (∀ k : ℕ, 0 < runs k) →
  (∀ k j : ℕ, j < runs k → directive (runStart k + j) = cycle k) →
  central 0 = [] →
  (∀ k : ℕ, shortestPalindrome (central k ++ [directive k]) (central (k + 1))) →
  (∀ w : List (Fin b),
    (∃ i : ℕ, List.ofFn (fun j : Fin w.length => word (i + j.val)) = w) ↔
    (∃ k i : ℕ, i + w.length ≤ (central k).length ∧
      ((central k).drop i).take w.length = w)) →
  (d = 2 ∨ ∀ threshold : ℕ, ∃ k : ℕ, threshold ≤ k ∧ 3 ≤ runs k) →
  irrationalityExponent = diophantineExponent
