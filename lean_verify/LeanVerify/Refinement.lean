import LeanVerify.Correctness
namespace LeanVerify
def kitsune_nine_tail_morpherInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (kitsune_nine_tail_morpherMint kitsune_nine_tail_morpherInit 2 (2 * kitsune_nine_tail_morpherUnitCostWei)).isSome = true := by decide
example : kitsune_nine_tail_morpherMint { kitsune_nine_tail_morpherInit with locked := 2 } 1 kitsune_nine_tail_morpherUnitCostWei = none := by decide
example : kitsune_nine_tail_morpherAcceptOwner kitsune_nine_tail_morpherInit 0 = none := by decide
end LeanVerify
