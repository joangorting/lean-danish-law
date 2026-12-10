import DkLaw.Basic

namespace DkLaw.D.B19730010405
open DkLaw

def law : Law :=
  ⟨"B19730010405", "/eli/lta/1973/104", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområder (Sager vedrørende EF's markedsordninger for sukker og stivelse m.v. og import af visse gartneri- og landbrugsprodukter)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19730010405
