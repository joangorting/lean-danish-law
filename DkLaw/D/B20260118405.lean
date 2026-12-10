import DkLaw.Basic

namespace DkLaw.D.B20260118405
open DkLaw

def law : Law :=
  ⟨"B20260118405", "/eli/lta/2026/1184", "BEKH",
   "Bekendtgørelse om takster for vederlag til offentlige forsvarere, visse beskikkede advokater m.v.", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20260118405
