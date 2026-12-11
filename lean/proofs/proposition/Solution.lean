-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Combinatorics.PerfectMatchings.SushkovKPMultiplicativityRefutation

open D5.S3.Combinatorics.PerfectMatchings

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  have frobenius_eq : SushkovKP.frobenius = SushkovKPMultiplicativityRefutation.frobenius := by
    funext a n
    simp only [SushkovKP.frobenius, SushkovKPMultiplicativityRefutation.frobenius,
      SushkovKP.zPartition, DeformedJucysMurphyC2.zPartition,
      SushkovKP.zExponent, DeformedJucysMurphyC2.zExponent,
      SushkovKP.powerSumMonomial, DeformedJucysMurphyC2.powerSumMonomial,
      SushkovKP.partitionExponent, DeformedJucysMurphyC2.partitionExponent,
      SushkovKP.variableWeight, DeformedJucysMurphyC2.variableWeight,
      Nat.succ_eq_add_one, Nat.pred_eq_sub_one, Nat.mul_comm]
  have residue_eq : SushkovKP.residue = SushkovKPMultiplicativityRefutation.residue := rfl
  simpa only [wishpool_target_prop, SushkovKPMultiplicativityRefutation.claim,
    frobenius_eq, residue_eq,
    SushkovKP.Multiplicative, SushkovKPMultiplicativityRefutation.Multiplicative] using
    SushkovKPMultiplicativityRefutation.result
