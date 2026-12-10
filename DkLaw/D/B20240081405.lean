import DkLaw.Basic

namespace DkLaw.D.B20240081405
open DkLaw

def law : Law :=
  ⟨"B20240081405", "/eli/lta/2024/814", "BEKH",
   "Bekendtgørelse om tilskud fra Dyrevelfærdspuljen 2024", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 2, []⟩ (.node .leaf "17" ⟨"active", 3, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "1", 1⟩, ⟨"§ 4", "3", 0⟩, ⟨"§ 9", "1", 1⟩, ⟨"§ 10", "1", 1⟩, ⟨"§ 12, stk. 1", "7", 0⟩, ⟨"§ 12, stk. 2", "7", 0⟩, ⟨"§ 14", "16", 0⟩, ⟨"§ 14", "17", 0⟩, ⟨"§ 15", "4", 0⟩, ⟨"§ 17, stk. 1", "16", 0⟩, ⟨"§ 17, stk. 1", "14", 0⟩, ⟨"§ 17, stk. 2", "14", 0⟩, ⟨"§ 17, stk. 3", "4", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240081405
