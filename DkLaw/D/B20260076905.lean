import DkLaw.Basic

namespace DkLaw.D.B20260076905
open DkLaw

def law : Law :=
  ⟨"B20260076905", "/eli/lta/2026/769", "BEKH",
   "Bekendtgørelse om opsigelse af fartøjstilladelsesandele til fiskeri af blåmuslinger i Bælthavet og vestlige Østersø, samt i Isefjord", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20260076905
