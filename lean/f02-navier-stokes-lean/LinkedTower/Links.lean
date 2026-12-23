import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.NoncommRing

/-!
# Ordered links, moving-frame algebra and full-block transport

Source: geometry README sections 3–6 and later Tower/S13 ALIGNMENT.md.
These are identities in a possibly noncommutative ring/group. The moving-frame
variables are first-jet values: this file proves the transformation algebra,
not a derivative-existence theorem. No global section is assumed or constructed.
-/
namespace LinkedTower.Links

section Group
variable {G : Type*} [Group G]

def change (g h : G) : G := g⁻¹ * h

theorem change_twice (g₁ g₂ h : G) :
    change g₂ (change g₁ h) = change (g₁ * g₂) h := by
  simp [change, mul_assoc]

theorem local_reconstruction (frame g h : G) :
    (frame * g) * change g h = frame * h := by
  simp [change, mul_assoc]

theorem triple_link (frameA frameB frameC : G) :
    (frameA⁻¹ * frameB) * (frameB⁻¹ * frameC) = frameA⁻¹ * frameC := by
  simp [mul_assoc]

/-- Chronological increments act on the left; their order is retained. -/
def orderedProduct : List G → G
  | [] => 1
  | g :: rest => orderedProduct rest * g

theorem ordered_append (past future : List G) :
    orderedProduct (past ++ future) = orderedProduct future * orderedProduct past := by
  induction past with
  | nil => simp [orderedProduct]
  | cons g rest ih => simp [orderedProduct, ih, mul_assoc]

/-- The loop-closing factor is part of the transport, even for the same base point. -/
theorem closing_retained (history : List G) (closing h : G) :
    orderedProduct (history ++ [closing]) * h =
      closing * (orderedProduct history * h) := by
  simp [ordered_append, orderedProduct, mul_assoc]

structure RetainedRecord where
  seed : G
  history : List G

def RetainedRecord.endpoint (r : RetainedRecord (G := G)) : G :=
  orderedProduct r.history * r.seed

/-- Equal endpoints need not identify records. Even an identity event is retained. -/
theorem retained_history_not_endpoint (seed : G) :
    (RetainedRecord.mk seed []).endpoint = (RetainedRecord.mk seed [1]).endpoint ∧
    (RetainedRecord.mk seed [] : RetainedRecord (G := G)) ≠ RetainedRecord.mk seed [1] := by
  constructor
  · simp [RetainedRecord.endpoint, orderedProduct]
  · intro h
    have := congrArg RetainedRecord.history h
    simp at this

def conjugate (g x : G) : G := g * x * g⁻¹

/-- Relative-effect change preserves the checkpoint operator exactly. -/
theorem checkpoint_effect (ga gb effect : G) :
    conjugate gb (conjugate (gb⁻¹ * ga) effect) = conjugate ga effect := by
  simp [conjugate, mul_assoc]
end Group

section Ring
variable {R : Type*} [Ring R]

/-- Actual reader effects need not be invertible: this applies to projectors and zero. -/
theorem checkpoint_effect_arbitrary (ga gai gb gbi effect : R)
    (hb : gb * gbi = 1) :
    gb * ((gbi * ga) * effect * (gai * gb)) * gbi = ga * effect * gai := by
  calc
    gb * ((gbi * ga) * effect * (gai * gb)) * gbi =
        (gb * gbi) * (ga * effect * gai) * (gb * gbi) := by noncomm_ring
    _ = ga * effect * gai := by rw [hb, one_mul, mul_one]

def gauge (g gi dg A : R) : R := gi * A * g + gi * dg
def movedVelocity (gi dg h dh : R) : R := gi * dh - gi * dg * gi * h

/-- The inhomogeneous connection term cancels the moving-chart derivative term. -/
theorem moving_covariant_velocity (g gi dg A h dh : R) (hinv : g * gi = 1) :
    movedVelocity gi dg h dh + gauge g gi dg A * (gi * h) =
      gi * (dh + A * h) := by
  simp only [movedVelocity, gauge, add_mul, mul_add, mul_assoc]
  simp only [← mul_assoc g gi h, hinv, one_mul]
  noncomm_ring

/-- Gauge changes compose with the product-rule differential, in the supplied order. -/
theorem gauge_composition (g gi dg k ki dk A : R) (hg : gi * g = 1) :
    gauge k ki dk (gauge g gi dg A) =
      gauge (g * k) (ki * gi) (dg * k + g * dk) A := by
  simp only [gauge, mul_add, add_mul, mul_assoc]
  simp only [← mul_assoc gi g dk, hg, one_mul]
  exact add_assoc _ _ _

/-- Two-sided frame changes preserve an arbitrary full cross-sector block. -/
theorem full_block_recovery (gs gsi gt gti block : R)
    (hs : gs * gsi = 1) (ht : gt * gti = 1) :
    gs * (gsi * block * gt) * gti = block := by
  calc
    gs * (gsi * block * gt) * gti = (gs * gsi) * block * (gt * gti) := by
      noncomm_ring
    _ = block := by rw [hs, ht, one_mul, mul_one]

/-- Full finite-block action can be factored without deleting any cross-sector term. -/
theorem factored_full_action {ι : Type*} (sectors : Finset ι)
    (gsi : R) (blocks frames vectors : ι → R) :
    (∑ j ∈ sectors, gsi * blocks j * frames j * vectors j) =
      gsi * ∑ j ∈ sectors, blocks j * (frames j * vectors j) := by
  simp only [Finset.mul_sum, mul_assoc]

end Ring
end LinkedTower.Links
