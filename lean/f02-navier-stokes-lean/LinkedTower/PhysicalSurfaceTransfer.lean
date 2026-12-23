import LinkedTower.SurfaceData
import LinkedTower.GreatSphereFrame

/-! The actual original oriented great-sphere geometry of every surface cell. -/
namespace LinkedTower.PhysicalSurfaceTransfer
open Set LinkedTower.AreaStokes LinkedTower.Sp2Transfer
open LinkedTower.GreatSphereFrame LinkedTower.SurfaceData
open scoped Interval
noncomputable section

def embeddingLinear (F : OrientedFrame) : Vec →ₗ[ℝ] Base where
  toFun := F.embed
  map_add' := F.embed_add
  map_smul' := F.embed_smul

def embedding (F : OrientedFrame) : Vec →L[ℝ] Base := (embeddingLinear F).toContinuousLinearMap

def physicalDensity (F : OrientedFrame) (S : Surface) (z : Plane) : ℝ :=
  signedSphereDensity F.frame (F.embed (S.point z))
    (fderiv ℝ (fun w => F.embed (S.point w)) z (1,0))
    (fderiv ℝ (fun w => F.embed (S.point w)) z (0,1))

theorem physical_density_eq (F : OrientedFrame) (S : Surface) (z : Plane)
    (hz : z∈S.domain) : physicalDensity F S z=S.density z := by
  have hd := ((S.smooth z hz).contDiffAt (S.domain_open.mem_nhds hz)).differentiableAt
    (by norm_num)
  have he : fderiv ℝ (fun w => F.embed (S.point w)) z =
      (embedding F).comp (fderiv ℝ S.point z) :=
    ((embedding F).hasFDerivAt.comp z hd.hasFDerivAt).fderiv
  unfold physicalDensity
  rw [he]
  exact frameMap_signedDensity F.frame F.orthonormal _ _ _

theorem rectangle_area_eq (F : OrientedFrame) (S : Surface) (a c b d : ℝ)
    (hrect : uIcc a b ×ˢ uIcc c d ⊆ S.domain) :
    (∫ s in a..b, ∫ t in c..d, physicalDensity F S (s,t))=S.area a c b d := by
  apply GridIntegration.rectangle_integral_congr
  intro z hz
  exact physical_density_eq F S z (hrect hz)

end
end LinkedTower.PhysicalSurfaceTransfer
