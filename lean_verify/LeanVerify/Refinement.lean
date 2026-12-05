import LeanVerify.Correctness
namespace LeanVerify
def chronos_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (chronos_kitMint chronos_kitInit 2 (2 * chronos_kitUnitCostWei)).isSome = true := by decide
example : chronos_kitMint { chronos_kitInit with locked := 2 } 1 chronos_kitUnitCostWei = none := by decide
example : chronos_kitAcceptOwner chronos_kitInit 0 = none := by decide
end LeanVerify
