import LeanVerify.Correctness
namespace LeanVerify
def fhegate_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (fhegate_gateMint fhegate_gateInit 2 (2 * fhegate_gateUnitCostWei)).isSome = true := by decide
example : fhegate_gateMint { fhegate_gateInit with locked := 2 } 1 fhegate_gateUnitCostWei = none := by decide
example : fhegate_gateAcceptOwner fhegate_gateInit 0 = none := by decide
end LeanVerify
