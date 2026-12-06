import LeanVerify.State
namespace LeanVerify
def vagus_nerve_pacemakerMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * vagus_nerve_pacemakerUnitCostWei then none
  else if st.totalSupply + amount > vagus_nerve_pacemakerMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def vagus_nerve_pacemakerAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
