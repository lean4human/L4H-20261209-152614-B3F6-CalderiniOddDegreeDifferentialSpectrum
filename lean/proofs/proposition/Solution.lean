-- trureturing-ref: 70996b960d2cd874030af808348326f314616b98
import Target
import D5.S3.Arith.FiniteFields.CalderiniOddSpectrum

universe u

theorem wishpool_solution : wishpool_target_prop.{u} := by
  intro F _ _ _ m hm hm₃ hq
  exact D5.S3.Arith.FiniteFields.CalderiniOddSpectrum.result (F := F) m hm hm₃ hq
