import Mathlib

open Set Function Filter MeasureTheory TopologicalSpace
open scoped Ordinal Cardinal ENNReal Topology

def wishpool_target_prop : Prop :=
  let Coord (a : Ordinal.{0}) := Set.Iio a
  let Cube (a : Ordinal.{0}) := Coord a → Bool
  let Label := Coord (ω₁ : Ordinal.{0})
  let Stage := {a : Label // (ω : Ordinal.{0}) ≤ a.1}
  let restrict {b a : Ordinal.{0}} (h : b ≤ a) (x : Cube a) : Cube b :=
    fun i => x ⟨i.1, lt_of_lt_of_le i.2 h⟩
  let next (a : Stage) : Label :=
    ⟨Order.succ a.1.1, (Cardinal.isSuccLimit_omega 1).succ_lt a.1.2⟩
  let stepLe (a : Stage) : a.1 ≤ next a :=
    show a.1.1 ≤ Order.succ a.1.1 from Order.le_succ _
  let last (a : Stage) : Coord (next a).1 :=
    ⟨a.1.1, by
      change a.1.1 < Order.succ a.1.1
      exact Order.lt_succ a.1.1⟩
  ∃ (carrier : (a : Label) → Set (Cube a.1))
    (compatible : ∀ (a b : Label) (h : a ≤ b) (x : carrier b),
      restrict h x.1 ∈ carrier a),
    let K (a : Label) : Type 1 := carrier a
    let project (a b : Label) (h : a ≤ b) (x : K b) : K a :=
      ⟨restrict h x.1, compatible a b h x⟩
    let threads (l : Ordinal.{0}) (hl : l ≤ ω₁) : Set (Cube l) :=
      {x | ∀ a : Coord l, restrict (le_of_lt a.2) x ∈ carrier ⟨a.1, a.2.trans_le hl⟩}
    let finalCarrier := threads ω₁ le_rfl
    let T : Type 1 := finalCarrier
    letI stageMeasurable : (a : Label) → MeasurableSpace (K a) :=
      fun a => borel (K a)
    let Support (a : Label) : Type 1 :=
      {u : ℕ → Clopens (K a) // (∀ n, (u n : Set (K a)).Nonempty) ∧
        Pairwise (fun m n => Disjoint (u m : Set (K a)) (u n : Set (K a)))}
    let RegularSigned (a : Label) : Type 1 :=
      {s : SignedMeasure (K a) // Measure.Regular s.toJordanDecomposition.posPart ∧
        Measure.Regular s.toJordanDecomposition.negPart}
    let Admissible (a : Label) (v : Support a) : Type 1 :=
      {s : ℕ → RegularSigned a // ∀ n,
        (s n).1.totalVariation univ = 1 ∧
        (s n).1.totalVariation (v.1 n : Set (K a))ᶜ = 0 ∧
        (1 / 2 : ℝ≥0∞) ≤ (s n).1.toJordanDecomposition.posPart univ}
    let along (s : Set ℕ) : Filter ℕ := atTop ⊓ Filter.principal s
    (∀ a, IsClosed (carrier a) ∧ (carrier a).Nonempty) ∧
    (∀ (a b : Label) (h : a ≤ b), Surjective (project a b h)) ∧
    (∀ a : Label, a.1 ≤ ω → carrier a = univ) ∧
    (∀ a : Stage, ∃ Y Z : Set (K a.1),
      IsClosed Y ∧ IsClosed Z ∧ Y ∪ Z = univ ∧
      carrier (next a) = {x | ∃ y : K a.1,
        restrict (stepLe a) x = y.1 ∧
        ((y ∈ Y ∧ x (last a) = false) ∨ (y ∈ Z ∧ x (last a) = true))}) ∧
    (∀ l : Label, ω < l.1 → Order.IsSuccLimit l.1 →
      carrier l = threads l.1 l.2.le) ∧
    IsClosed finalCarrier ∧ finalCarrier.Nonempty ∧
    (∀ (a : Label) (y : K a), ∃ x : T, restrict a.2.le x.1 = y.1) ∧
    ∃ (U : (a : Stage) → Label → Support a.1)
      (V : (a : Stage) → Support a.1)
      (nu : (a : Stage) → Label → Admissible a.1 (V a))
      (row : Stage → Stage) (label : Stage → Label)
      (I : Stage → Label → Set ℕ)
      (J : Stage → Label → Label → Set ℕ)
      (N : Stage → Label → Bool → Set ℕ),
      let lift (r : Stage) (d a : Label) (h : r.1 ≤ a) (n : ℕ)
          (s : RegularSigned a) : Prop :=
        s.1.totalVariation univ = 1 ∧ s.1.map (project r.1 a h) = ((nu r d).1 n).1
      (∀ a, Surjective (U a) ∧ Surjective (nu a)) ∧
      (Bijective (fun a : Stage => (row a, label a)) ∨
        ∀ (r : Stage) (d base : Label),
          ∃ a : Stage, base < a.1 ∧ row a = r ∧ label a = d) ∧
      (∀ a : Stage, ∃ hr : row a ≤ a, label a ≤ a.1 ∧
        ∀ n, ((V a).1 n : Set (K a.1)) =
          project (row a).1 a.1 hr ⁻¹' ((U (row a) (label a)).1 n : Set (K (row a).1))) ∧
      (∀ (r : Stage) (d a : Label), r.1 < a → d < a → J r d a ⊆ I r a) ∧
      (∀ (r : Stage) (d : Label), Disjoint (N r d false) (N r d true)) ∧
      (∀ (r : Stage) (d a : Label) (e : Bool),
        r.1 < a → d < a → (J r d a ∩ N r d e).Infinite) ∧
      (∀ (r : Stage) (a b : Label), r.1 < a → a ≤ b → (I r b \ I r a).Finite) ∧
      (∀ (r : Stage) (d a b : Label),
        r.1 < a → d < a → a ≤ b → (J r d b \ J r d a).Finite) ∧
      (∀ (r : Stage) (a : Label) (hr : r.1 < a) (i : Coord a.1), r.1.1 ≤ i.1 →
        ∀ᶠ n in along (I r a), ∀ x y : K a,
          project r.1 a hr.le x ∈ ((V r).1 n : Set (K r.1)) →
          project r.1 a hr.le y ∈ ((V r).1 n : Set (K r.1)) →
          project r.1 a hr.le x = project r.1 a hr.le y → x.1 i = y.1 i) ∧
      (∀ (r : Stage) (d a : Label) (hr : r.1 < a), d < a →
        ∀ s : ℕ → RegularSigned a, (∀ n, lift r d a hr.le n (s n)) →
          ∃ m : RegularSigned a, ∀ f : C(K a, ℝ),
            Tendsto (fun n => ∫ᵛ x, f x ∂•((s n).1)) (along (J r d a))
              (𝓝 (∫ᵛ x, f x ∂•(m.1)))) ∧
      (∀ a : Stage, ∀ (hr : row a ≤ a) (s : ℕ → RegularSigned (next a)),
        (∀ n, lift (row a) (label a) (next a)
          (le_trans (show (row a).1 ≤ a.1 from hr) (stepLe a)) n (s n)) →
          let cylinder : Set (K (next a)) := {x | x.1 (last a) = true}
          {n | (1 / 6 : ℝ) ≤ (s n).1 cylinder}.Infinite ∧
            {n | (s n).1 cylinder = 0}.Infinite) ∧
      ∃ C : ℕ → Set T,
        (∀ n, IsCompact (C n) ∧ (C n).Nonempty) ∧
        ∀ n, ∃ A B : Set T, A ⊆ C n ∧ B ⊆ C n ∧ Disjoint A B ∧
          Nonempty (C (n + 1) ≃ₜ A) ∧ Nonempty (C (n + 1) ≃ₜ B)
