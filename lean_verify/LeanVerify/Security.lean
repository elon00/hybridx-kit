import LeanVerify.Invariants
namespace LeanVerify
theorem hybridx_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hybridx_kitMint st amt val = none := by
  simp [hybridx_kitMint, hLock]

theorem hybridx_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hybridx_kitUnitCostWei) : hybridx_kitMint st amt val = none := by
  unfold hybridx_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem hybridx_kit_zero_owner_rejected (st : ContractState) :
    hybridx_kitAcceptOwner st 0 = none := by
  simp [hybridx_kitAcceptOwner]
end LeanVerify
