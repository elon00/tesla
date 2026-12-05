import LeanVerify.Correctness
namespace LeanVerify
def teslaInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (teslaMint teslaInit 2 (2 * teslaUnitCostWei)).isSome = true := by decide
example : teslaMint { teslaInit with locked := 2 } 1 teslaUnitCostWei = none := by decide
example : teslaAcceptOwner teslaInit 0 = none := by decide
end LeanVerify
