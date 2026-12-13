import Mathlib

/- Degree-six reduction. Inputs to the scalar lemmas are the moments in PROOF.md.
   repair is independent of the Fourier argument. -/
namespace BooleanComplexity

theorem granularitySlack (a : ℤ) : 2 * max (a-1) 0 ≤ a*(a-1) ∧
    2 * max (-a) 0 ≤ a*(a-1) := by
  rcases le_or_gt a 0 with h|h
  · rw [max_eq_right (show a-1 ≤ 0 by omega), max_eq_left (show 0 ≤ -a by omega)]
    have ha : a = 0 ∨ a ≤ -1 := by omega
    rcases ha with h1|h1
    · subst a; decide
    constructor <;> nlinarith
  · rw [max_eq_left (show 0 ≤ a-1 by omega), max_eq_right (show -a ≤ 0 by omega)]
    have ha : a = 1 ∨ 2 ≤ a := by omega
    rcases ha with h1|h1
    · subst a; decide
    constructor <;> nlinarith

theorem oddVanish (x y p : ℤ) (h : 64*(x-y) = 2*p)
    (hp : -12 ≤ p ∧ p ≤ 12) : x = y := by omega

-- u = F20, r = 20 - F19, D = 190 - F2, L = weighted slack.
theorem filter20 (t a b c d e g u r D L : ℤ)
    (h0 : t+a+b+c+d+e+g=0)
    (h1 : a+2*b+3*c+4*d+5*e+6*g = -640)
    (h2 : b+3*c+6*d+10*e+15*g = -16*(190+D))
    (h20 : t-a+b-c+d-e+g=64*u)
    (h19 : 20*t-18*a+16*b-14*c+12*d-10*e+8*g=64*(20-r))
    (hL : L=64*t-t*t+a+b-c-d+e+g)
    (hu : 0 ≤ u) (hr : 0 ≤ r) (hD : 0 ≤ D) (h : 0 ≤ L) :
    u=0 ∧ r=0 ∧ D=0 ∧ L=(t-25)*(32-t) ∧ L ≤ 12 ∧ 25 ≤ t ∧ t ≤ 32 := by
  have hid : L + 16*D + 208*u + 16*r = (t-25)*(32-t) := by linarith
  have hmax : (t-25)*(32-t) ≤ 12 := by
    have hh : t ≤ 28 ∨ 29 ≤ t := by omega
    rcases hh with hh|hh <;> nlinarith
  have hs : u=0 ∧ r=0 ∧ D=0 := by omega
  refine ⟨hs.1, hs.2.1, hs.2.2, by omega, by omega, ?_, ?_⟩
  · by_contra! ht; nlinarith
  · by_contra! ht; nlinarith

theorem tripleCount (t b d g Z : ℤ)
    (h0 : t+b+d+g=0) (h1 : 2*b+4*d+6*g = -640)
    (h2 : b+6*d+15*g = -3040) (h3 : 4*d+20*g = -8*(1140-Z)) :
    Z=440-t := by linarith

theorem localCost (z f b s n : ℤ) (hf : 0 ≤ f)
    (hm : b-s=4*(f+z-2)) (hn : 0 ≤ n) (hs : -s ≤ n) :
    3 * max (z-2) 0 ≤ max (b-1) 0 + n := by omega

theorem countAfterRepair (t L bad edges : ℤ)
    (hL : L = (t-25)*(32-t)) (hbad : 6*bad ≤ 15*L)
    (he : 440-t-bad ≤ edges) : 381 ≤ edges := by
  have ht : t ≤ 28 ∨ 29 ≤ t := by omega
  rcases ht with ht|ht <;> nlinarith

open Finset
-- For a family of local constraints, remove at most the total excess.
theorem repair {E Q : Type} [DecidableEq E] [DecidableEq Q]
    (A : Finset E) (P : Finset Q) (localEdges : Q → Finset E) :
    ∃ B ⊆ A, (∀ q ∈ P, (B ∩ localEdges q).card ≤ 2) ∧
      A.card ≤ B.card + ∑ q ∈ P, ((A ∩ localEdges q).card - 2) := by
  induction P using Finset.induction_on with
  | empty => exact ⟨A, Subset.rfl, by simp, by simp⟩
  | @insert q P hq ih =>
    obtain ⟨B, hBA, hgood, hsize⟩ := ih
    let I := B ∩ localEdges q
    obtain ⟨C,hC,hcard⟩ := Finset.exists_subset_card_eq
      (s := I) (show I.card - 2 ≤ I.card by omega)
    have hCB : C ⊆ B := hC.trans inter_subset_left
    refine ⟨B \ C, sdiff_subset.trans hBA, ?_, ?_⟩
    · intro r hr
      rcases mem_insert.mp hr with rfl|h
      · have eq : (B \ C) ∩ localEdges r = (B ∩ localEdges r) \ C := by
          ext; simp; tauto
        rw [eq,card_sdiff_of_subset hC,hcard]
        change I.card - (I.card - 2) ≤ 2
        omega
      · exact le_trans (card_le_card (inter_subset_inter sdiff_subset Subset.rfl)) (hgood r h)
    · have hi : I.card ≤ (A ∩ localEdges q).card :=
        card_le_card (inter_subset_inter hBA Subset.rfl)
      rw [sum_insert hq, card_sdiff_of_subset hCB,hcard]
      omega

-- The only extremal input needed is that the repaired family cannot have 381 edges.
theorem obstruction {E Q H : Type} [DecidableEq E] [DecidableEq Q]
    (A : Finset E) (P : Finset Q) (U : Finset H)
    (loc : Q → Finset E) (inc : Q → H → ℤ) (f b : Q → ℤ) (c : H → ℤ) (t : ℤ)
    (ha : (A.card : ℤ) = 440-t)
    (hf : ∀ q ∈ P, 0 ≤ f q)
    (hi : ∀ q ∈ P, ∀ h ∈ U, 0 ≤ inc q h)
    (hd : ∀ h ∈ U, ∑ q ∈ P, inc q h = 15)
    (hm : ∀ q ∈ P, b q - ∑ h ∈ U, inc q h * c h =
      4 * (f q + ((A ∩ loc q).card : ℤ) - 2))
    (hl : (∑ q ∈ P, b q*(b q-1)) + ∑ h ∈ U, c h*(c h-1) ≤ (t-25)*(32-t))
    (hex : ∀ B ⊆ A, (∀ q ∈ P, (B ∩ loc q).card ≤ 2) → B.card ≤ 380) : False := by
  have localBound (q : Q) (hq : q ∈ P) :
      6 * ((((A ∩ loc q).card - 2 : ℕ) : ℤ)) ≤
      b q*(b q-1) + ∑ h ∈ U, inc q h * (c h*(c h-1)) := by
    let v := ∑ h ∈ U, inc q h * max (-c h) 0
    have hv : 0 ≤ v := sum_nonneg fun h hh => mul_nonneg (hi q hq h hh) (le_max_right _ _)
    have hs : -(∑ h ∈ U, inc q h * c h) ≤ v := by
      rw [← sum_neg_distrib]
      exact sum_le_sum fun h hh => by
        rw [← mul_neg]; exact mul_le_mul_of_nonneg_left (le_max_left _ _) (hi q hq h hh)
    have hv' : 2*v ≤ ∑ h ∈ U, inc q h * (c h*(c h-1)) := by
      unfold v
      rw [mul_sum]
      exact sum_le_sum fun h hh => by
        rw [mul_left_comm]; exact mul_le_mul_of_nonneg_left (granularitySlack _).2 (hi q hq h hh)
    have hcost := localCost _ _ _ _ _ (hf q hq) (hm q hq) hv hs
    have hq' := (granularitySlack (b q)).1
    omega
  have hb := sum_le_sum localBound
  rw [← mul_sum, sum_add_distrib, sum_comm (s := P) (t := U)] at hb
  have heq : (∑ h ∈ U, ∑ q ∈ P, inc q h * (c h*(c h-1))) =
      15 * ∑ h ∈ U, c h*(c h-1) := by
    rw [mul_sum]
    exact sum_congr rfl fun h hh => by rw [← sum_mul, hd h hh]
  rw [heq] at hb
  have hn : 0 ≤ ∑ q ∈ P, b q*(b q-1) := sum_nonneg fun q _ => by
    have h := (granularitySlack (b q)).1; omega
  obtain ⟨B, hBA, hg, hsize⟩ := repair A P loc
  have hsmall := hex B hBA hg
  have hsize' : (A.card : ℤ) ≤ (B.card : ℤ) +
      ∑ q ∈ P, (((A ∩ loc q).card - 2 : ℕ) : ℤ) := by exact_mod_cast hsize
  have hbig := countAfterRepair t _ _ (B.card : ℤ) rfl
    (show 6 * (∑ q ∈ P, (((A ∩ loc q).card - 2 : ℕ) : ℤ)) ≤ 15*((t-25)*(32-t)) by linarith)
    (by linarith)
  omega

#print axioms obstruction
#print axioms granularitySlack
#print axioms oddVanish
#print axioms filter20
#print axioms tripleCount
#print axioms localCost
#print axioms countAfterRepair
#print axioms repair
end BooleanComplexity
