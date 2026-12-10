import DkLaw.Basic

namespace DkLaw.D.B20060016405
open DkLaw

def law : Law :=
  ⟨"B20060016405", "/eli/lta/2006/164", "BEKH",
   "Bekendtgørelse for Færøerne om kerneopgaver i investeringsforeninger, specialforeninger, godkendte fåmandsforeninger, hedgeforeninger og investeringsforvaltningsselskaber", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060016405
