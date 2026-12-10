import DkLaw.Basic

namespace DkLaw.D.B20020959505
open DkLaw

def law : Law :=
  ⟨"B20020959505", "/eli/retsinfo/2002/9595", "BEKH",
   "Bestemmelser om præstationsnormer for flyvemaskiner, hvis maksimalt tilladte startvægt overstiger 5.700 kg, og som anvendes til rute- eller charterflyvning (BL 5-14, 3. udgave)", "BL 5-14, 3. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20020959505
