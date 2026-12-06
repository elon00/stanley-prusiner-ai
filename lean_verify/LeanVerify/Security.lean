import LeanVerify.Invariants
namespace LeanVerify
theorem stanley_prusiner_ai_curve_price_nonzero (supply : Nat) :
    stanley_prusiner_aiCurvePrice supply > 0 := by
  unfold stanley_prusiner_aiCurvePrice stanley_prusiner_aiInitialPrice
  omega

theorem stanley_prusiner_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : stanley_prusiner_aiDisburse st caller amt = none := by
  simp [stanley_prusiner_aiDisburse, hAuth]

theorem stanley_prusiner_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : stanley_prusiner_aiDisburse st caller amt = none := by
  unfold stanley_prusiner_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
