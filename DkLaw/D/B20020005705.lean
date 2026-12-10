import DkLaw.Basic

namespace DkLaw.D.B20020005705
open DkLaw

def law : Law :=
  ⟨"B20020005705", "/eli/lta/2002/57", "BEKH",
   "Bekendtgørelse om ophævelse af lov nr. 66 af 23. marts 1965 om ferskvandsfiskeri", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20020005705
