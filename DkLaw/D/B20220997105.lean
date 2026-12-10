import DkLaw.Basic

namespace DkLaw.D.B20220997105
open DkLaw

def law : Law :=
  ⟨"B20220997105", "/eli/retsinfo/2022/9971", "BEKH",
   "BL 1-16 Bestemmelser om ophævelse af bestemmelser om udvidet terræn advarselssystem (Enhanced Ground Proximity Warning System) Udgave 4, 5. september 2022", "BL 1-16, 4. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20220997105
