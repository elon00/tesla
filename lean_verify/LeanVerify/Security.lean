import LeanVerify.Invariants
namespace LeanVerify
theorem tesla_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : teslaMint st amt val = none := by
  simp [teslaMint, hLock]

theorem tesla_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * teslaUnitCostWei) : teslaMint st amt val = none := by
  unfold teslaMint
  simp [Nat.not_le_of_lt hUnder]

theorem tesla_zero_owner_rejected (st : ContractState) :
    teslaAcceptOwner st 0 = none := by
  simp [teslaAcceptOwner]
end LeanVerify
