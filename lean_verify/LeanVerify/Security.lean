import LeanVerify.Invariants
namespace LeanVerify
theorem shors_algorithm_order_finding_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : shors_algorithm_order_findingExecute st n c sig = none := by
  simp [shors_algorithm_order_findingExecute, hP]

theorem shors_algorithm_order_finding_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    shors_algorithm_order_findingExecute st n c false = none := by
  simp [shors_algorithm_order_findingExecute]

theorem shors_algorithm_order_finding_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : shors_algorithm_order_findingExecute st n c sig = none := by
  unfold shors_algorithm_order_findingExecute
  rw [hSeen]
  simp
end LeanVerify
