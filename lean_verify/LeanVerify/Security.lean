import LeanVerify.Invariants
namespace LeanVerify
theorem energygrid_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : energygrid_aiExecute st n c sig = none := by
  simp [energygrid_aiExecute, hP]

theorem energygrid_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    energygrid_aiExecute st n c false = none := by
  simp [energygrid_aiExecute]

theorem energygrid_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : energygrid_aiExecute st n c sig = none := by
  unfold energygrid_aiExecute
  rw [hSeen]
  simp
end LeanVerify
