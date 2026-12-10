import DkLaw.Basic

namespace DkLaw.D.B19890050105
open DkLaw

def law : Law :=
  ⟨"B19890050105", "/eli/lta/1989/501", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområde (sager vedrørende jagtloven og Vildtforvaltningen)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19890050105
