import DkLaw.Basic

namespace DkLaw.D.B20250022805
open DkLaw

def law : Law :=
  ⟨"B20250022805", "/eli/lta/2025/228", "BEKH",
   "Bekendtgørelse om oprettelse og administration af samt tilskud til kystvandråd", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf))) "20" ⟨"active", 5, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 2, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node (.node .leaf "24" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 6, stk. 1", "12", 0⟩, ⟨"§ 6, stk. 1", "5", 0⟩, ⟨"§ 7", "1", 0⟩, ⟨"§ 7", "2", 0⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 17", "12", 0⟩, ⟨"§ 17", "16", 0⟩, ⟨"§ 18", "13", 1⟩, ⟨"§ 19", "15", 0⟩, ⟨"§ 20, stk. 1", "1", 0⟩, ⟨"§ 20, stk. 1", "2", 0⟩, ⟨"§ 20, stk. 5", "1", 0⟩, ⟨"§ 20, stk. 5", "2", 0⟩, ⟨"§ 20, stk. 5", "20", 1⟩, ⟨"§ 21, stk. 2", "20", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250022805
