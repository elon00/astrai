import LeanVerify.Invariants
namespace LeanVerify
theorem astrai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : astraiMint st amt val = none := by
  simp [astraiMint, hLock]

theorem astrai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * astraiUnitCostWei) : astraiMint st amt val = none := by
  unfold astraiMint
  simp [Nat.not_le_of_lt hUnder]

theorem astrai_zero_owner_rejected (st : ContractState) :
    astraiAcceptOwner st 0 = none := by
  simp [astraiAcceptOwner]
end LeanVerify
