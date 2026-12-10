import DkLaw.Basic

namespace DkLaw.D.B20060133205
open DkLaw

def law : Law :=
  ⟨"B20060133205", "/eli/lta/2006/1332", "BEKH",
   "Bekendtgørelse om rederiers bidrag til den særlige sygesikringsordning for søfarende", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 4, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060133205
