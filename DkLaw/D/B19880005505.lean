import DkLaw.Basic

namespace DkLaw.D.B19880005505
open DkLaw

def law : Law :=
  ⟨"B19880005505", "/eli/lta/1988/55", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelser om forbud mod ophold i og passage af Forsvarets skydepladser.", "",
   (.node .leaf "1" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19880005505
