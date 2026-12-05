import LeanVerify.Invariants
namespace LeanVerify
theorem jacques_monod_ai_curve_price_nonzero (supply : Nat) :
    jacques_monod_aiCurvePrice supply > 0 := by
  unfold jacques_monod_aiCurvePrice jacques_monod_aiInitialPrice
  omega

theorem jacques_monod_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : jacques_monod_aiDisburse st caller amt = none := by
  simp [jacques_monod_aiDisburse, hAuth]

theorem jacques_monod_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : jacques_monod_aiDisburse st caller amt = none := by
  unfold jacques_monod_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
