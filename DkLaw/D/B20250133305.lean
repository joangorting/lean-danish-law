import DkLaw.Basic

namespace DkLaw.D.B20250133305
open DkLaw

def law : Law :=
  ⟨"B20250133305", "/eli/lta/2025/1333", "BEKH",
   "Bekendtgørelse om Skatterådets satser for 2026 vedrørende fradrag for befordring mellem hjem og arbejdsplads og udbetaling af skattefri godtgørelse for erhvervsmæssig befordring", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 4, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 6", "2", 0⟩, ⟨"§ 10", "4", 1⟩, ⟨"§ 11", "4", 0⟩, ⟨"§ 13", "4", 0⟩, ⟨"§ 14", "4", 0⟩, ⟨"§ 14", "12", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250133305
