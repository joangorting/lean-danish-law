import DkLaw.Basic

namespace DkLaw.D.B20060018205
open DkLaw

def law : Law :=
  ⟨"B20060018205", "/eli/lta/2006/182", "BEKH",
   "Bekendtgørelse for Færøerne om beregning af emissions- og indløsningspriser ved tegning og indløsning af andele i investeringsforeninger, specialforeninger, godkendte fåmandsforeninger og hedgeforenin", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060018205
