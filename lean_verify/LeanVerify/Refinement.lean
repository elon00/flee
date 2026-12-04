import LeanVerify.Correctness
namespace LeanVerify
def fleeInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (fleeMint fleeInit 2 (2 * fleeUnitCostWei)).isSome = true := by decide
example : fleeMint { fleeInit with locked := 2 } 1 fleeUnitCostWei = none := by decide
example : fleeAcceptOwner fleeInit 0 = none := by decide
end LeanVerify
