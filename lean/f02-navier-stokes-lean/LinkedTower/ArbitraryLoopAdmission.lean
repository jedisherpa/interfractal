import LinkedTower.SphereLoopData
import LinkedTower.SphereChart

/-! Actual chart segments and spanning cones constructed from arbitrary finite
piecewise-C¹ sphere loops. The original indexed pieces are retained in γ. -/
namespace LinkedTower.SphereLoopData
open LinkedTower.Hopf LinkedTower.CircleTransport LinkedTower.GlobalAreaHolonomy
open LinkedTower.GeometricChains LinkedTower.AreaStokes LinkedTower.SphereBasis
open LinkedTower.IntervalConeAdmission
noncomputable section

def FrameChoice.planarPiece {m : ℕ} {γ : Loop m} (C : FrameChoice γ) (i : Fin (m+1)) :
    IntervalConeAdmission.Segment :=
  SphereChart.segment (C.rotatedPoint i) (C.rotatedVelocity i)
    (C.rotated_derivative i) (C.rotated_velocityContinuous i) (C.chart_positive i)

def FrameChoice.planarPieces {m : ℕ} {γ : Loop m} (C : FrameChoice γ) :
    List IntervalConeAdmission.Segment := List.ofFn C.planarPiece

theorem FrameChoice.chart_represents {m : ℕ} {γ : Loop m} (C : FrameChoice γ)
    (i : Fin (m+1)) (t : ℝ) (ht : t ∈ parameterInterval) :
    sphereChart false ((C.planarPiece i).coordinates t) = C.rotatedPoint i t :=
  SphereChart.segment_represents (C.rotatedPoint i) (C.rotatedVelocity i)
    (C.rotated_derivative i) (C.rotated_velocityContinuous i) (C.chart_positive i)
    (C.rotated_unit i) t ht

/-- Exact reconstruction of every point of every original segment. -/
theorem FrameChoice.original_point {m : ℕ} {γ : Loop m} (C : FrameChoice γ)
    (i : Fin (m+1)) (t : ℝ) (ht : t ∈ parameterInterval) :
    recover C.center C.tangent (sphereChart false ((C.planarPiece i).coordinates t)) =
      (γ.pieces i).point t := by
  rw [C.chart_represents i t ht, C.reconstruction]

theorem FrameChoice.chart_closed {m : ℕ} {γ : Loop m} (C : FrameChoice γ)
    (i : Fin (m+1)) :
    (C.planarPiece i).coordinates 1 = (C.planarPiece (i+1)).coordinates 0 :=
  congrArg SphereChart.stereographic (C.rotated_closed i)

theorem FrameChoice.chart_frames_closed {m : ℕ} {γ : Loop m} (C : FrameChoice γ)
    (n : Q) (i : Fin (m+1)) :
    localFrame n false ((C.planarPiece i).coordinates 1) =
      localFrame n false ((C.planarPiece (i+1)).coordinates 0) :=
  congrArg (localFrame n false) (C.chart_closed i)

def FrameChoice.sphereCone {m : ℕ} {γ : Loop m} (C : FrameChoice γ)
    (i : Fin (m+1)) (r t : ℝ) : Vec3 :=
  recover C.center C.tangent (sphereChart false ((C.planarPiece i).cone r t))

theorem FrameChoice.cone_boundary {m : ℕ} {γ : Loop m} (C : FrameChoice γ)
    (i : Fin (m+1)) (t : ℝ) (ht : t ∈ parameterInterval) :
    C.sphereCone i 1 t = (γ.pieces i).point t := by
  rw [FrameChoice.sphereCone, IntervalConeAdmission.Segment.cone_outer]
  exact C.original_point i t ht

theorem FrameChoice.cone_radial_join {m : ℕ} {γ : Loop m} (C : FrameChoice γ)
    (i : Fin (m+1)) (r : ℝ) :
    C.sphereCone i (1-r) 1 = C.sphereCone (i+1) (1-r) 0 := by
  unfold FrameChoice.sphereCone
  rw [IntervalConeAdmission.Segment.shared_radial_edge _ _ (C.chart_closed i)]

theorem FrameChoice.cone_center {m : ℕ} {γ : Loop m} (C : FrameChoice γ)
    (i : Fin (m+1)) (t : ℝ) : C.sphereCone i 0 t = C.center := by
  norm_num [FrameChoice.sphereCone, IntervalConeAdmission.Segment.cone_center, sphereChart,
    sphere0, sphere1, sphere2, AreaStokes.Q, AreaStokes.P, denominator, recover]

def FrameChoice.area {m : ℕ} {γ : Loop m} (C : FrameChoice γ) : ℝ :=
  fanArea C.planarPieces

def FrameChoice.transport {m : ℕ} {γ : Loop m} (C : FrameChoice γ)
    (n : Q) (hn : n*n = -1) : Q := chronologicalTransport C.planarPieces n hn

/-- Arbitrary finite piecewise-C¹ sphere loop, with its spanning cones constructed. -/
theorem FrameChoice.area_holonomy {m : ℕ} {γ : Loop m} (C : FrameChoice γ)
    (n : Q) (hpure : n.re = 0) (hunit : Quaternion.normSq n = 1) :
    C.transport n (unit_axis_square n hpure hunit) =
      NormedSpace.exp ((-C.area/2) • n) := by
  unfold FrameChoice.transport FrameChoice.area
  rw [chronologicalTransport_eq_linked, linkedTransport_eq_phase, fan_integral]
  rw [← exp_axis n hpure hunit]
  congr 2
  ring

/-- The proper-chart admission exists for every raw loop, without a supplied certificate. -/
theorem arbitrary_loop_admission {m : ℕ} (γ : Loop m) :
    ∃ C : FrameChoice γ,
      (∀ i t, t ∈ parameterInterval → C.sphereCone i 1 t = (γ.pieces i).point t) ∧
      (∀ i r, C.sphereCone i (1-r) 1 = C.sphereCone (i+1) (1-r) 0) ∧
      (∀ n : Q, ∀ hpure : n.re = 0, ∀ hunit : Quaternion.normSq n = 1,
        C.transport n (unit_axis_square n hpure hunit) =
          NormedSpace.exp ((-C.area/2) • n)) :=
  ⟨chooseFrame γ, (chooseFrame γ).cone_boundary, (chooseFrame γ).cone_radial_join,
    (chooseFrame γ).area_holonomy⟩

end
end LinkedTower.SphereLoopData
