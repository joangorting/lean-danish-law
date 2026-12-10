import DkLaw.Basic

namespace DkLaw.D.B19910007605
open DkLaw

def law : Law :=
  ⟨"B19910007605", "/eli/lta/1991/76", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområde (sager vedrørende landbrugsskoler og gartnerskoler)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19910007605
