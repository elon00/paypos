import LeanVerify.Correctness
namespace LeanVerify
def payposInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (payposMint payposInit 2 (2 * payposUnitCostWei)).isSome = true := by decide
example : payposMint { payposInit with locked := 2 } 1 payposUnitCostWei = none := by decide
example : payposAcceptOwner payposInit 0 = none := by decide
end LeanVerify
