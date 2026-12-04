import LeanVerify.Correctness
namespace LeanVerify
def reapxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (reapxMint reapxInit 2 (2 * reapxUnitCostWei)).isSome = true := by decide
example : reapxMint { reapxInit with locked := 2 } 1 reapxUnitCostWei = none := by decide
example : reapxAcceptOwner reapxInit 0 = none := by decide
end LeanVerify
