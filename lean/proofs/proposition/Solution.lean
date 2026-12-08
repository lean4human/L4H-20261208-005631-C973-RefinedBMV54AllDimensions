-- trureturing-ref: 5946c2135a8058501e3e5253290a7f766ae1443c
import Target
import D5.S3.Quantum.Analysis.RefinedBMV54

open scoped Matrix.Norms.L2Operator

private theorem words_eq (a b : ℕ) : bmvWords a b = RefinedBMV.balancedWords a b := by
  fun_induction bmvWords a b <;> simp_all only [RefinedBMV.balancedWords]

private theorem eval_eq {d : ℕ} (A B : Matrix (Fin d) (Fin d) ℂ) (w : List Bool) :
    bmvEval A B w = RefinedBMV.evalWord A B w := by
  induction w with
  | nil => rfl
  | cons letter word ih =>
      cases letter <;> simp only [bmvEval, RefinedBMV.evalWord, ih]

theorem wishpool_solution : wishpool_target_prop := by
  intro d H K hH hK
  rw [bmvWordMean54, le_div_iff₀ (by norm_num : (0 : ℝ) < 126), words_eq]
  simpa only [Function.comp_def, eval_eq, mul_comm] using
    RefinedBMV.exponential_bound54 H K hH hK
