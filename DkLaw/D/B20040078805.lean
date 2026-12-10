import DkLaw.Basic

namespace DkLaw.D.B20040078805
open DkLaw

def law : Law :=
  ⟨"B20040078805", "/eli/lta/2004/788", "BEKH",
   "Bekendtgørelse for Færøerne om opgørelse og indberetning af store engagementer for pengeinstitutter m.v.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20040078805
