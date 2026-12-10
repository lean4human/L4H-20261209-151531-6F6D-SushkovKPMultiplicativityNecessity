import Mathlib

/-!
Matvey Sushkov, arXiv:2611.02795v1, §6, item 1 (p. 29), necessity clause.
At H ≡ 1 and N = 1, (6.1) has the original class-sum coefficients in every
degree. Equation (2.15) gives the Frobenius map used here. The weighted
formulation follows TrureTuring's SushkovKPMultiplicativityRefutation.
-/

abbrev SushkovKP.Coefficients := (n : ℕ) → Nat.Partition n → ℂ
abbrev SushkovKP.PowerSum := MvPolynomial ℕ ℂ
abbrev SushkovKP.Times := MvPolynomial (Sum ℕ ℕ) ℂ

/-- Index i denotes the variable of weight i + 1. -/
def SushkovKP.variableWeight (i : ℕ) : ℕ := i + 1

noncomputable def SushkovKP.partitionExponent {n : ℕ} (ρ : Nat.Partition n) :
    Finsupp ℕ ℕ :=
  (ρ.parts.map Nat.pred).toFinsupp

noncomputable def SushkovKP.zExponent (d : Finsupp ℕ ℕ) : ℕ :=
  d.prod fun (i m : ℕ) => SushkovKP.variableWeight i ^ m * Nat.factorial m

noncomputable def SushkovKP.zPartition {n : ℕ} (ρ : Nat.Partition n) : ℕ :=
  SushkovKP.zExponent (SushkovKP.partitionExponent ρ)

noncomputable def SushkovKP.powerSumMonomial {n : ℕ} (ρ : Nat.Partition n) :
    SushkovKP.PowerSum :=
  MvPolynomial.monomial (SushkovKP.partitionExponent ρ) 1

/-- The weight-n component of the Frobenius image of the class-sum family. -/
noncomputable def SushkovKP.frobenius (a : SushkovKP.Coefficients) (n : ℕ) :
    SushkovKP.PowerSum :=
  Finset.sum Finset.univ fun (ρ : Nat.Partition n) =>
    (a n ρ / (SushkovKP.zPartition ρ : ℂ)) • SushkovKP.powerSumMonomial ρ

private noncomputable def sushkovKPTimeDifference : PowerSeries SushkovKP.Times :=
  PowerSeries.mk fun
    | 0 => 0
    | i + 1 => MvPolynomial.X (Sum.inl i) - MvPolynomial.X (Sum.inr i)

noncomputable def SushkovKP.timeExponential : PowerSeries SushkovKP.Times :=
  (PowerSeries.exp SushkovKP.Times).subst sushkovKPTimeDifference

/-- The Miwa shift in p_j = j t_j, with the factor z^j included on p_j. -/
noncomputable def SushkovKP.scaledMiwa (side : ℕ → Sum ℕ ℕ) (ε : ℂ) :
    SushkovKP.PowerSum →+* PowerSeries SushkovKP.Times :=
  MvPolynomial.eval₂Hom (PowerSeries.C.comp MvPolynomial.C) fun (i : ℕ) =>
    PowerSeries.C
      (MvPolynomial.C (SushkovKP.variableWeight i : ℂ) * MvPolynomial.X (side i)) *
      PowerSeries.X ^ SushkovKP.variableWeight i + PowerSeries.C (MvPolynomial.C ε)

/-- In output weight d, only pairs of input weights with m + n = d + 1 contribute. -/
noncomputable def SushkovKP.residue (τ : ℕ → SushkovKP.PowerSum) (d : ℕ) :
    SushkovKP.Times :=
  Finset.sum (Finset.HasAntidiagonal.antidiagonal (d + 1)) fun (mn : ℕ × ℕ) =>
    PowerSeries.coeff d
      (SushkovKP.scaledMiwa Sum.inl (-1) (τ mn.1) *
        SushkovKP.scaledMiwa Sum.inr 1 (τ mn.2) * SushkovKP.timeExponential)

/-- One scalar per positive part size, with repeated parts included in the product. -/
def SushkovKP.Multiplicative (a : SushkovKP.Coefficients) : Prop :=
  ∃ b : ℕ → ℂ, ∀ (n : ℕ) (ρ : Nat.Partition n),
    a n ρ = (ρ.parts.map fun (j : ℕ) => b (j - 1)).prod

/-- The normalized KP necessity implication at H ≡ 1 and N = 1. -/
def wishpool_target_prop : Prop :=
  ∀ a : SushkovKP.Coefficients, MvPolynomial.constantCoeff (SushkovKP.frobenius a 0) = 1 →
    (∀ (d : ℕ), SushkovKP.residue (SushkovKP.frobenius a) d = 0) → SushkovKP.Multiplicative a
