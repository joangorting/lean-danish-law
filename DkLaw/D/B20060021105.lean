import DkLaw.Basic

namespace DkLaw.D.B20060021105
open DkLaw

def law : Law :=
  ⟨"B20060021105", "/eli/lta/2006/211", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om tandlægers ret til at iværksætte generel analgesi.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060021105
