import DkLaw.Basic

namespace DkLaw.D.B20040099305
open DkLaw

def law : Law :=
  ⟨"B20040099305", "/eli/lta/2004/993", "BEKH",
   "Bekendtgørelse om ikrafttræden af visse bestemmelser i lov om offentlige betalinger m.v.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20040099305
