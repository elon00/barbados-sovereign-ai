import LeanVerify.Invariants
namespace LeanVerify
theorem barbados_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : barbados_sovereign_aiExecute st n c sig = none := by
  simp [barbados_sovereign_aiExecute, hP]

theorem barbados_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    barbados_sovereign_aiExecute st n c false = none := by
  simp [barbados_sovereign_aiExecute]

theorem barbados_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : barbados_sovereign_aiExecute st n c sig = none := by
  unfold barbados_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
