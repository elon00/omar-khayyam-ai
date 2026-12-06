import LeanVerify.Invariants
namespace LeanVerify
theorem omar_khayyam_ai_curve_price_nonzero (supply : Nat) :
    omar_khayyam_aiCurvePrice supply > 0 := by
  unfold omar_khayyam_aiCurvePrice omar_khayyam_aiInitialPrice
  omega

theorem omar_khayyam_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : omar_khayyam_aiDisburse st caller amt = none := by
  simp [omar_khayyam_aiDisburse, hAuth]

theorem omar_khayyam_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : omar_khayyam_aiDisburse st caller amt = none := by
  unfold omar_khayyam_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
