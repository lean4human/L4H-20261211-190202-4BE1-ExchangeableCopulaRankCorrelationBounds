import Mathlib

open MeasureTheory

def wishpool_target_prop : Prop :=
  let threeHalves := fun t : ℝ => t * Real.sqrt t
  let knot := fun n : ℕ => -1 + 2 / (n : ℝ)
  let band := fun n : ℕ => Set.Icc (knot n) (knot (n - 1))
  let phi := fun (index : ℕ) (t : ℝ) =>
    let n : ℝ := (index : ℝ);
    -1 - 4 / n ^ 2 + 3 / n + 3 * t / n -
      (n - 2) * threeHalves (n - 2 + n * t) / (Real.sqrt 2 * n ^ 2 * Real.sqrt (n - 1))
  let exchangeableNegative := fun (index : ℕ) (t : ℝ) =>
    let n : ℝ := (index : ℝ)
    if index % 2 = 1 then phi index t
    else
      min
        (3 * t / (n + 1) - (2 + (n - 1) * n) / (n + 1) ^ 2 -
          (n - 3) * threeHalves (n - 1 + (n + 1) * t) / (2 * (n + 1) ^ 2 * Real.sqrt (n - 1)))
        (3 * t / n - ((n - 2) ^ 2 + n) / n ^ 2 -
          (n - 4) * threeHalves (n - 2 + n * t) / (2 * n ^ 2 * Real.sqrt (n - 2)))
  let breakpoint : ℝ := (3 - 2 * Real.sqrt 2) / 2
  let uniform : Measure ℝ := volume.restrict (Set.Icc (0 : ℝ) 1)
  ∀ μ : Measure (ℝ × ℝ),
    μ Set.univ = 1 →
    Measure.map Prod.fst μ = uniform →
    Measure.map Prod.snd μ = uniform →
    let cdf := fun x y : ℝ => (μ {p : ℝ × ℝ | p.1 ≤ x ∧ p.2 ≤ y}).toReal
    (∀ x ∈ Set.Icc (0 : ℝ) 1, ∀ y ∈ Set.Icc (0 : ℝ) 1, cdf x y = cdf y x) →
    let tau : ℝ := 4 * (∫ p, cdf p.1 p.2 ∂μ) - 1
    let rho : ℝ := 12 * (∫ p, p.1 * p.2 ∂μ) - 3
    (tau = -1 → -1 ≤ rho) ∧
    (∀ n : ℕ, 3 ≤ n → tau ∈ band n → exchangeableNegative n tau ≤ rho) ∧
    (tau ∈ Set.Icc 0 breakpoint → (-1 + 6 * tau - 3 * threeHalves tau) / 2 ≤ rho) ∧
    (tau ∈ Set.Icc breakpoint 1 → -4 / 9 + tau + threeHalves (1 + 3 * tau) / 18 ≤ rho) ∧
    (tau = 1 → rho ≤ 1) ∧
    (∀ n : ℕ, 2 ≤ n → -tau ∈ band n → rho ≤ -phi n (-tau))
