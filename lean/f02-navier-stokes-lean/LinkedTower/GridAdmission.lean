import LinkedTower.ArbitraryLoopAdmission
import Mathlib.Topology.UniformSpace.HeineCantor
import Mathlib.Algebra.Order.Archimedean.Real.Basic

/-! A common finite grid and fixed north/south chart admission derived from
actual continuous surface data. No chart-cover certificate is an input. -/
namespace LinkedTower.GridAdmission
open Set LinkedTower.AreaStokes
noncomputable section

def square : Set Plane := Icc (0:ℝ) 1 ×ˢ Icc (0:ℝ) 1
def knot (N k : ℕ) : ℝ := (k:ℝ)/(N:ℝ)
def cell (N : ℕ) (i j : Fin N) : Set Plane :=
  Icc (knot N i) (knot N (i+1)) ×ˢ Icc (knot N j) (knot N (j+1))
def anchor (N : ℕ) (i j : Fin N) : Plane := (knot N i,knot N j)
def southChoice (x : ℝ) : Bool := decide (x < 0)
def chartDenominator (south : Bool) (x : ℝ) : ℝ := if south then 1-x else 1+x

theorem knot_zero (N : ℕ) : knot N 0 = 0 := by simp [knot]

theorem knot_self (N : ℕ) (hN : 0 < N) : knot N N = 1 :=
  div_self (by exact_mod_cast hN.ne')

theorem knot_step (N k : ℕ) : knot N (k+1)-knot N k = 1/(N:ℝ) := by
  simp only [knot, Nat.cast_add, Nat.cast_one]
  ring

theorem knot_bounds (N : ℕ) (hN : 0 < N) (k : ℕ) (hk : k ≤ N) :
    knot N k ∈ Icc (0:ℝ) 1 := by
  have hn : (0:ℝ) < N := by exact_mod_cast hN
  constructor
  · exact div_nonneg (Nat.cast_nonneg k) hn.le
  · exact (div_le_one hn).2 (by exact_mod_cast hk)

theorem knot_mono (N : ℕ) {i j : ℕ} (h : i ≤ j) : knot N i ≤ knot N j :=
  div_le_div_of_nonneg_right (by exact_mod_cast h) (Nat.cast_nonneg N)

theorem anchor_mem_cell (N : ℕ) (i j : Fin N) : anchor N i j ∈ cell N i j :=
  ⟨⟨le_rfl,knot_mono N (Nat.le_succ _)⟩,⟨le_rfl,knot_mono N (Nat.le_succ _)⟩⟩

theorem cell_subset_square (N : ℕ) (hN : 0 < N) (i j : Fin N) : cell N i j ⊆ square := by
  intro z hz
  exact ⟨⟨(knot_bounds N hN i i.isLt.le).1.trans hz.1.1,
    hz.1.2.trans (knot_bounds N hN (i+1) i.isLt).2⟩,
    ⟨(knot_bounds N hN j j.isLt.le).1.trans hz.2.1,
    hz.2.2.trans (knot_bounds N hN (j+1) j.isLt).2⟩⟩

theorem cell_distance (N : ℕ) (i j : Fin N) (z : Plane) (hz : z ∈ cell N i j) :
    dist z (anchor N i j) ≤ 1/(N:ℝ) := by
  rw [Prod.dist_eq]
  dsimp only [anchor]
  apply max_le
  · rw [Real.dist_eq, abs_of_nonneg (sub_nonneg.mpr hz.1.1)]
    exact (sub_le_sub_right hz.1.2 _).trans_eq (knot_step N i)
  · rw [Real.dist_eq, abs_of_nonneg (sub_nonneg.mpr hz.2.1)]
    exact (sub_le_sub_right hz.2.2 _).trans_eq (knot_step N j)

theorem choice_margin (x y : ℝ) (h : |x-y| < 1/2) :
    1/2 < chartDenominator (southChoice y) x := by
  rw [abs_lt] at h
  by_cases hy : y < 0
  · simp [chartDenominator,southChoice,hy]
    linarith
  · simp [chartDenominator,southChoice,hy]
    linarith

theorem cell_pair_distance (N : ℕ) (i j : Fin N) (z w : Plane)
    (hz : z ∈ cell N i j) (hw : w ∈ cell N i j) : dist z w ≤ 1/(N:ℝ) := by
  rw [Prod.dist_eq]
  apply max_le
  · rw [Real.dist_eq, abs_le]
    have h := knot_step N i
    constructor <;> linarith [hz.1.1,hz.1.2,hw.1.1,hw.1.2]
  · rw [Real.dist_eq, abs_le]
    have h := knot_step N j
    constructor <;> linarith [hz.2.1,hz.2.2,hw.2.1,hw.2.2]

/-- Every point is covered, including all grid boundaries and corners. -/
theorem interval_cover (a : ℕ → ℝ) (n : ℕ) (x : ℝ)
    (hx : x ∈ Icc (a 0) (a (n+1))) :
    ∃ i : Fin (n+1), x ∈ Icc (a i) (a (i+1)) := by
  induction n with
  | zero => exact ⟨0,by simpa using hx⟩
  | succ n ih =>
    by_cases h : x ≤ a (n+1)
    · obtain ⟨i,hi⟩ := ih ⟨hx.1,h⟩
      exact ⟨i.castSucc,by simpa using hi⟩
    · exact ⟨Fin.last (n+1),⟨(not_le.mp h).le,hx.2⟩⟩

theorem grid_covers (N : ℕ) (hN : 0 < N) (z : Plane) (hz : z ∈ square) :
    ∃ i j : Fin N, z ∈ cell N i j := by
  cases N with
  | zero => omega
  | succ n =>
    have he : knot (n+1) (n+1) = 1 := by
      exact div_self (by exact_mod_cast Nat.succ_ne_zero n)
    have h0 : knot (n+1) 0 = 0 := by simp [knot]
    obtain ⟨i,hi⟩ := interval_cover (knot (n+1)) n z.1 (by simpa [he,h0] using hz.1)
    obtain ⟨j,hj⟩ := interval_cover (knot (n+1)) n z.2 (by simpa [he,h0] using hz.2)
    exact ⟨i,j,hi,hj⟩

/-- The common size controls any two points of each closed cell. -/
theorem exists_common_grid_oscillation {ι : Type*} [Fintype ι] (height : ι → Plane → ℝ)
    (hc : ∀ i, ContinuousOn (height i) square) :
    ∃ N : ℕ, 0 < N ∧ ∀ k (i j : Fin N) z w, z ∈ cell N i j → w ∈ cell N i j →
      |height k z-height k w| < 1/2 := by
  let heights : Plane → (ι → ℝ) := fun z k => height k z
  have hh : ContinuousOn heights square := continuousOn_pi.2 hc
  have compact : IsCompact square := isCompact_Icc.prod isCompact_Icc
  obtain ⟨δ,hδ,hd⟩ := Metric.uniformContinuousOn_iff.mp
    (compact.uniformContinuousOn_of_continuous hh) (1/2) (by norm_num)
  obtain ⟨N,hN,hsmall⟩ := Real.exists_nat_pos_inv_lt hδ
  refine ⟨N,hN,?_⟩
  intro k i j z w hz hw
  have hdist := hd z (cell_subset_square N hN i j hz) w
    (cell_subset_square N hN i j hw)
    ((cell_pair_distance N i j z w hz hw).trans_lt (by simpa [one_div] using hsmall))
  exact (dist_le_pi_dist (heights z) (heights w) k).trans_lt hdist

/-- A single subdivision size works for every cell in any finite surface family.
Only its actual height-coordinate continuity is needed for this admission. -/
theorem exists_common_grid {ι : Type*} [Fintype ι] (height : ι → Plane → ℝ)
    (hc : ∀ i, ContinuousOn (height i) square) :
    ∃ N : ℕ, 0 < N ∧ ∀ k (i j : Fin N) z, z ∈ cell N i j →
      1/2 < chartDenominator (southChoice (height k (anchor N i j))) (height k z) := by
  obtain ⟨N,hN,h⟩ := exists_common_grid_oscillation height hc
  exact ⟨N,hN,fun k i j z hz => choice_margin _ _
    (h k i j z (anchor N i j) hz (anchor_mem_cell N i j))⟩

end
end LinkedTower.GridAdmission
