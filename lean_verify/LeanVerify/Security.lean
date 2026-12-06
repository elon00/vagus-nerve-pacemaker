import LeanVerify.Invariants
namespace LeanVerify
theorem vagus_nerve_pacemaker_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : vagus_nerve_pacemakerMint st amt val = none := by
  simp [vagus_nerve_pacemakerMint, hLock]

theorem vagus_nerve_pacemaker_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * vagus_nerve_pacemakerUnitCostWei) : vagus_nerve_pacemakerMint st amt val = none := by
  unfold vagus_nerve_pacemakerMint
  simp [Nat.not_le_of_lt hUnder]

theorem vagus_nerve_pacemaker_zero_owner_rejected (st : ContractState) :
    vagus_nerve_pacemakerAcceptOwner st 0 = none := by
  simp [vagus_nerve_pacemakerAcceptOwner]
end LeanVerify
