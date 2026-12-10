import DkLaw.Basic

namespace DkLaw.D.B20020099005
open DkLaw

def law : Law :=
  ⟨"B20020099005", "/eli/lta/2002/990", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om gebyr for tilsyn i arbejdsmiljømæssigt særligt belastede brancher", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20020099005
