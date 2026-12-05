import LeanVerify.Correctness
namespace LeanVerify
def hybridx_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hybridx_kitMint hybridx_kitInit 2 (2 * hybridx_kitUnitCostWei)).isSome = true := by decide
example : hybridx_kitMint { hybridx_kitInit with locked := 2 } 1 hybridx_kitUnitCostWei = none := by decide
example : hybridx_kitAcceptOwner hybridx_kitInit 0 = none := by decide
end LeanVerify
