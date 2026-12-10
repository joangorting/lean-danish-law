import DkLaw.Basic

namespace DkLaw.D.B20060020105
open DkLaw

def law : Law :=
  ⟨"B20060020105", "/eli/lta/2006/201", "BEKH",
   "Bekendtgørelse for Færøerne om oplysninger i investeringsforeningers, specialforeningers, godkendte fåmandsforeningers og hedgeforeningers prospekter", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060020105
