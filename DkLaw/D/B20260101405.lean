import DkLaw.Basic

namespace DkLaw.D.B20260101405
open DkLaw

def law : Law :=
  ⟨"B20260101405", "/eli/lta/2026/1014", "BEKH",
   "Bekendtgørelse om normalhandelsværdier for heste og kreaturer mv.", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20260101405
