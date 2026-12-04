import LeanVerify.Correctness
namespace LeanVerify
def curaxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (curaxMint curaxInit 2 (2 * curaxUnitCostWei)).isSome = true := by decide
example : curaxMint { curaxInit with locked := 2 } 1 curaxUnitCostWei = none := by decide
example : curaxAcceptOwner curaxInit 0 = none := by decide
end LeanVerify
