import LeanVerify.Invariants
namespace LeanVerify
theorem kitsune_nine_tail_morpher_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : kitsune_nine_tail_morpherMint st amt val = none := by
  simp [kitsune_nine_tail_morpherMint, hLock]

theorem kitsune_nine_tail_morpher_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * kitsune_nine_tail_morpherUnitCostWei) : kitsune_nine_tail_morpherMint st amt val = none := by
  unfold kitsune_nine_tail_morpherMint
  simp [Nat.not_le_of_lt hUnder]

theorem kitsune_nine_tail_morpher_zero_owner_rejected (st : ContractState) :
    kitsune_nine_tail_morpherAcceptOwner st 0 = none := by
  simp [kitsune_nine_tail_morpherAcceptOwner]
end LeanVerify
