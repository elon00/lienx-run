import LeanVerify.Invariants
namespace LeanVerify
theorem lienx_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : lienx_runMint st amt val = none := by
  simp [lienx_runMint, hLock]

theorem lienx_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * lienx_runUnitCostWei) : lienx_runMint st amt val = none := by
  unfold lienx_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem lienx_run_zero_owner_rejected (st : ContractState) :
    lienx_runAcceptOwner st 0 = none := by
  simp [lienx_runAcceptOwner]
end LeanVerify
