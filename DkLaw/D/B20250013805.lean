import DkLaw.Basic

namespace DkLaw.D.B20250013805
open DkLaw

def law : Law :=
  ⟨"B20250013805", "/eli/lta/2025/138", "BEKH",
   "Bekendtgørelse om tilskud til udsætning af åleyngel", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 5, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 3, []⟩ .leaf) "13" ⟨"active", 4, []⟩ .leaf)) "14" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 6, []⟩ .leaf) "16" ⟨"active", 5, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 2, []⟩ .leaf))) "19" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5", "6", 0⟩, ⟨"§ 11", "1", 0⟩, ⟨"§ 12, stk. 2", "11", 0⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 13, stk. 4", "18", 0⟩, ⟨"§ 14, stk. 3", "14", 1⟩, ⟨"§ 14, stk. 4", "18", 0⟩, ⟨"§ 15, stk. 3", "6", 0⟩, ⟨"§ 15, stk. 6", "18", 0⟩, ⟨"§ 16, stk. 1", "12", 0⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 18, stk. 1", "7", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250013805
