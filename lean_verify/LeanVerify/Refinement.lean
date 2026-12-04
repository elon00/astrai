import LeanVerify.Correctness
namespace LeanVerify
def astraiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (astraiMint astraiInit 2 (2 * astraiUnitCostWei)).isSome = true := by decide
example : astraiMint { astraiInit with locked := 2 } 1 astraiUnitCostWei = none := by decide
example : astraiAcceptOwner astraiInit 0 = none := by decide
end LeanVerify
