import DkLaw.Basic

namespace DkLaw.D.B20090082805
open DkLaw

def law : Law :=
  ⟨"B20090082805", "/eli/lta/2009/828", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse nr. 211 af 6. april 1998 om provstiudvalgskassernes budget, regnskab og revision m.v.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20090082805
