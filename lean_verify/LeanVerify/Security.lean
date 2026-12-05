import LeanVerify.Invariants
namespace LeanVerify
theorem fhegate_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : fhegate_gateMint st amt val = none := by
  simp [fhegate_gateMint, hLock]

theorem fhegate_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * fhegate_gateUnitCostWei) : fhegate_gateMint st amt val = none := by
  unfold fhegate_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem fhegate_gate_zero_owner_rejected (st : ContractState) :
    fhegate_gateAcceptOwner st 0 = none := by
  simp [fhegate_gateAcceptOwner]
end LeanVerify
