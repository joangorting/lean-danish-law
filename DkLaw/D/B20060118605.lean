import DkLaw.Basic

namespace DkLaw.D.B20060118605
open DkLaw

def law : Law :=
  ⟨"B20060118605", "/eli/lta/2006/1186", "BEKH",
   "Bekendtgørelse for Grønland om folkeregistrering m. v.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060118605
