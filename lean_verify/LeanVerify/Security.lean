import LeanVerify.Invariants
namespace LeanVerify
theorem ilya_prigogine_ai_curve_price_nonzero (supply : Nat) :
    ilya_prigogine_aiCurvePrice supply > 0 := by
  unfold ilya_prigogine_aiCurvePrice ilya_prigogine_aiInitialPrice
  omega

theorem ilya_prigogine_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : ilya_prigogine_aiDisburse st caller amt = none := by
  simp [ilya_prigogine_aiDisburse, hAuth]

theorem ilya_prigogine_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : ilya_prigogine_aiDisburse st caller amt = none := by
  unfold ilya_prigogine_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
