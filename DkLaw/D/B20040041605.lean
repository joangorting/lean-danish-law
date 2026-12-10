import DkLaw.Basic

namespace DkLaw.D.B20040041605
open DkLaw

def law : Law :=
  ⟨"B20040041605", "/eli/lta/2004/416", "BEKH",
   "Bekendtgørelse for Færøerne om udstedelse og gennemførelse af måletekniske bestemmelser", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20040041605
