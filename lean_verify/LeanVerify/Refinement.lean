import LeanVerify.Correctness
namespace LeanVerify
def spatialx_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (spatialx_kitMint spatialx_kitInit 2 (2 * spatialx_kitUnitCostWei)).isSome = true := by decide
example : spatialx_kitMint { spatialx_kitInit with locked := 2 } 1 spatialx_kitUnitCostWei = none := by decide
example : spatialx_kitAcceptOwner spatialx_kitInit 0 = none := by decide
end LeanVerify
