import LeanVerify.Invariants
namespace LeanVerify
theorem quantai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : quantaiMint st amt val = none := by
  simp [quantaiMint, hLock]

theorem quantai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * quantaiUnitCostWei) : quantaiMint st amt val = none := by
  unfold quantaiMint
  simp [Nat.not_le_of_lt hUnder]

theorem quantai_zero_owner_rejected (st : ContractState) :
    quantaiAcceptOwner st 0 = none := by
  simp [quantaiAcceptOwner]
end LeanVerify
