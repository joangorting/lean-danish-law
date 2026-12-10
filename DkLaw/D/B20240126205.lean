import DkLaw.Basic

namespace DkLaw.D.B20240126205
open DkLaw

def law : Law :=
  ⟨"B20240126205", "/eli/lta/2024/1262", "BEKH",
   "Bekendtgørelse om boligkravslisten for ægtefællesammenføring", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20240126205
