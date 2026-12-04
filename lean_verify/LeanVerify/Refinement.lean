import LeanVerify.Correctness
namespace LeanVerify
def dilitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (dilitMint dilitInit 2 (2 * dilitUnitCostWei)).isSome = true := by decide
example : dilitMint { dilitInit with locked := 2 } 1 dilitUnitCostWei = none := by decide
example : dilitAcceptOwner dilitInit 0 = none := by decide
end LeanVerify
