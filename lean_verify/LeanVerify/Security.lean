import LeanVerify.Invariants
namespace LeanVerify
theorem zkhom_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : zkhom_runMint st amt val = none := by
  simp [zkhom_runMint, hLock]

theorem zkhom_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * zkhom_runUnitCostWei) : zkhom_runMint st amt val = none := by
  unfold zkhom_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem zkhom_run_zero_owner_rejected (st : ContractState) :
    zkhom_runAcceptOwner st 0 = none := by
  simp [zkhom_runAcceptOwner]
end LeanVerify
