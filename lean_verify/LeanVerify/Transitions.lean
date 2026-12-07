import LeanVerify.State
namespace LeanVerify
def kitsune_nine_tail_morpherMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * kitsune_nine_tail_morpherUnitCostWei then none
  else if st.totalSupply + amount > kitsune_nine_tail_morpherMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def kitsune_nine_tail_morpherAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
