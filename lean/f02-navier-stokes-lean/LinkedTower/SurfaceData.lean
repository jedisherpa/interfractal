import LinkedTower.LocalSurfaceStokes
import LinkedTower.GridIntegration

/-! Ordinary smooth singular-surface data. The map extends smoothly to an open
neighborhood into the target sphere; no chart or area certificate is supplied. -/
namespace LinkedTower.SurfaceData
open Set LinkedTower.AreaStokes LinkedTower.Sp2Transfer LinkedTower.GridAdmission
open scoped BigOperators Interval
noncomputable section

abbrev Vec := Fin 3 → ℝ

structure Surface where
  domain : Set Plane
  domain_open : IsOpen domain
  point : Plane → Vec
  smooth : ContDiffOn ℝ 2 point domain
  unit : ∀ z ∈ domain, ∑ i, (point z i)^2 = 1

def Surface.density (S : Surface) (z : Plane) : ℝ :=
  triple (S.point z) (fderiv ℝ S.point z (1,0)) (fderiv ℝ S.point z (0,1))

def Surface.area (S : Surface) (a c b d : ℝ) : ℝ :=
  ∫ s in a..b, ∫ t in c..d, S.density (s,t)

theorem Surface.density_continuousOn (S : Surface) : ContinuousOn S.density S.domain := by
  have hp (i : Fin 3) := (contDiffOn_pi.mp S.smooth i).continuousOn
  have hd := S.smooth.continuousOn_fderiv_of_isOpen S.domain_open (by norm_num)
  have hv (v : Plane) (i : Fin 3) :
      ContinuousOn (fun z => fderiv ℝ S.point z v i) S.domain :=
    (continuous_apply i).comp_continuousOn (hd.clm_apply continuousOn_const)
  unfold Surface.density triple
  fun_prop

structure Square where
  surface : Surface
  contains_square : GridAdmission.square ⊆ surface.domain

def Square.area (S : Square) : ℝ := S.surface.area 0 0 1 1

theorem Square.grid_area (S : Square) (N : ℕ) (hN : 0 < N) :
    (∑ i : Fin N, ∑ j : Fin N,
      S.surface.area (knot N i) (knot N j) (knot N (i+1)) (knot N (j+1))) = S.area :=
  GridIntegration.grid_integral S.surface.density
    (S.surface.density_continuousOn.mono S.contains_square) N hN

theorem Square.height_continuousOn (S : Square) :
    ContinuousOn (fun z => S.surface.point z 0) GridAdmission.square :=
  ((contDiffOn_pi.mp S.surface.smooth 0).continuousOn).mono S.contains_square

end
end LinkedTower.SurfaceData
