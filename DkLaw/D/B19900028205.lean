import DkLaw.Basic

namespace DkLaw.D.B19900028205
open DkLaw

def law : Law :=
  ⟨"B19900028205", "/eli/lta/1990/282", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområder (sager vedrørende støtte til miljøforbedrende investeringer i mindre landbrug m.v.)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19900028205
