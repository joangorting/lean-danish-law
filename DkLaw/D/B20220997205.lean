import DkLaw.Basic

namespace DkLaw.D.B20220997205
open DkLaw

def law : Law :=
  ⟨"B20220997205", "/eli/retsinfo/2022/9972", "BEKH",
   "BL 5-11 Bestemmelser om ophævelse af bestemmelser om mindste sikre flyvehøjde for IFR-flyvning i offentlig lufttrafik Udgave 3, 5. september 2022", "BL 5-11, 3. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20220997205
