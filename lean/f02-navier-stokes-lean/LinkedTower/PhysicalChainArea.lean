import LinkedTower.PhysicalSurfaceTransfer
import LinkedTower.DuffyTriangle
import LinkedTower.ChainQuantization

/-! Actual signed area of integer triangle chains in the original great sphere.
The integrand uses the actual derivatives of the physically embedded surface.
Its coordinate equality is proved pointwise on the triangle domain. -/
namespace LinkedTower.PhysicalChainArea
open Set LinkedTower.AreaStokes LinkedTower.Sp2Transfer
open LinkedTower.GreatSphereFrame LinkedTower.DuffyTriangle
open LinkedTower.PhysicalSurfaceTransfer LinkedTower.ChainQuantization
open scoped Interval
noncomputable section

def triangleArea (F : OrientedFrame) (T : Triangle) : ℝ :=
  ∫ u in (0:ℝ)..1, ∫ v in (0:ℝ)..(1-u), physicalDensity F T.surface (u,v)

/-- The actual original oriented great-sphere area equals the coordinate triangle area. -/
theorem triangle_area_eq (F : OrientedFrame) (T : Triangle) : triangleArea F T=T.area := by
  unfold triangleArea Triangle.area
  apply intervalIntegral.integral_congr
  intro u hu
  have hu' : u∈Icc (0:ℝ) 1 := by simpa using hu
  apply intervalIntegral.integral_congr
  intro v hv
  have hv' : v∈Icc (0:ℝ) (1-u) := by
    simpa only [uIcc_of_le (sub_nonneg.mpr hu'.2)] using hv
  apply physical_density_eq F T.surface (u,v)
  exact T.contains_triangle ⟨hu'.1,hv'.1,by linarith [hv'.2]⟩

def physicalChainArea (F : OrientedFrame) : FreeAbelianGroup Triangle →+ ℝ :=
  FreeAbelianGroup.lift (triangleArea F)

/-- The equality respects every integer coefficient and arbitrary finite chain support. -/
theorem physicalChainArea_hom_eq (F : OrientedFrame) :
    physicalChainArea F=chainArea Triangle.area := by
  exact congrArg (fun f : Triangle → ℝ=>FreeAbelianGroup.lift f)
    (funext (triangle_area_eq F))

theorem physicalChainArea_eq (F : OrientedFrame) (c : FreeAbelianGroup Triangle) :
    physicalChainArea F c=chainArea Triangle.area c := by
  rw [physicalChainArea_hom_eq]

end
end LinkedTower.PhysicalChainArea
