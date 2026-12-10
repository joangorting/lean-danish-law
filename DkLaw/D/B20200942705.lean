import DkLaw.Basic

namespace DkLaw.D.B20200942705
open DkLaw

def law : Law :=
  ⟨"B20200942705", "/eli/retsinfo/2020/9427", "BEKH",
   "BL 5-38 Bestemmelser om ophævelse af bestemmelser om VFR-NAT flyvning med helikoptere Udgave 4, 25. juni 2020", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20200942705
