import LeanVerify.Correctness
namespace LeanVerify
def kadem_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (kadem_kitMint kadem_kitInit 2 (2 * kadem_kitUnitCostWei)).isSome = true := by decide
example : kadem_kitMint { kadem_kitInit with locked := 2 } 1 kadem_kitUnitCostWei = none := by decide
example : kadem_kitAcceptOwner kadem_kitInit 0 = none := by decide
end LeanVerify
