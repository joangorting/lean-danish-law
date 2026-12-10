import DkLaw.Basic

namespace DkLaw.D.B19700006005
open DkLaw

def law : Law :=
  ⟨"B19700006005", "/eli/lta/1970/60", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområde (Danmarks Forvaltningshøjskole)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19700006005
