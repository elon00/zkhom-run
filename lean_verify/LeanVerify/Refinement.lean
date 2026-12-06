import LeanVerify.Correctness
namespace LeanVerify
def zkhom_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (zkhom_runMint zkhom_runInit 2 (2 * zkhom_runUnitCostWei)).isSome = true := by decide
example : zkhom_runMint { zkhom_runInit with locked := 2 } 1 zkhom_runUnitCostWei = none := by decide
example : zkhom_runAcceptOwner zkhom_runInit 0 = none := by decide
end LeanVerify
