import Mathlib

open scoped Matrix.Norms.L2Operator

/-- Words in two letters with the indicated multiplicities. The first letter is
represented by `true` and the second by `false`. -/
def bmvWords : ℕ → ℕ → List (List Bool)
  | 0, 0 => [[]]
  | 0, b + 1 => (bmvWords 0 b).map (false :: ·)
  | a + 1, 0 => (bmvWords a 0).map (true :: ·)
  | a + 1, b + 1 =>
    (bmvWords a (b + 1)).map (true :: ·) ++ (bmvWords (a + 1) b).map (false :: ·)

/-- The ordered matrix product specified by a word. -/
def bmvEval {d : ℕ} (A B : Matrix (Fin d) (Fin d) ℂ) : List Bool → Matrix (Fin d) (Fin d) ℂ
  | [] => 1
  | true :: w => A * bmvEval A B w
  | false :: w => B * bmvEval A B w

/-- The arithmetic mean of the real parts of the 126 traces. For Hermitian
letters, reversal makes the mean of the complex traces real. -/
noncomputable def bmvWordMean54 {d : ℕ} (A B : Matrix (Fin d) (Fin d) ℂ) : ℝ :=
  ((bmvWords 5 4).map ((Complex.re ∘ Matrix.trace) ∘ bmvEval A B)).sum / 126

/-- Equation (1), lower inequality at (5,4), in all finite dimensions. -/
def wishpool_target_prop : Prop :=
  ∀ (d : ℕ) (H K : Matrix (Fin d) (Fin d) ℂ), H.IsHermitian → K.IsHermitian →
    (Matrix.trace (NormedSpace.exp ((5 : ℝ) • H + (4 : ℝ) • K))).re ≤
      bmvWordMean54 (NormedSpace.exp H) (NormedSpace.exp K)
