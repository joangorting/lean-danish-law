import DkLaw.Basic

namespace DkLaw.D.B20060020005
open DkLaw

def law : Law :=
  ⟨"B20060020005", "/eli/lta/2006/200", "BEKH",
   "Bekendtgørelse for Færøerne om, med hvilke clearingcentraler og betalingssystemer der kan indgås aftaler med retsvirkning i henhold til anordning om ikrafttræden for Færøerne af lov om værdipapirhande", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060020005
