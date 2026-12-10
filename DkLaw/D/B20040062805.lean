import DkLaw.Basic

namespace DkLaw.D.B20040062805
open DkLaw

def law : Law :=
  ⟨"B20040062805", "/eli/lta/2004/628", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om valg og sammensætning af bestyrelsen for en fond eller forening, der ejer et realkreditaktieselskab", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20040062805
