import LeanVerify.Correctness
namespace LeanVerify
def lienx_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (lienx_runMint lienx_runInit 2 (2 * lienx_runUnitCostWei)).isSome = true := by decide
example : lienx_runMint { lienx_runInit with locked := 2 } 1 lienx_runUnitCostWei = none := by decide
example : lienx_runAcceptOwner lienx_runInit 0 = none := by decide
end LeanVerify
