import DkLaw.Basic

namespace DkLaw.D.B20250107905
open DkLaw

def law : Law :=
  ⟨"B20250107905", "/eli/lta/2025/1079", "BEKH",
   "Bekendtgørelse om tilskud til skovrejsning", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 3, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 3, []⟩ (.node .leaf "18" ⟨"active", 7, []⟩ .leaf))) "19" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 5, []⟩ .leaf) "8" ⟨"active", 5, []⟩ (.node .leaf "9" ⟨"active", 5, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 7, stk. 1", "9", 0⟩, ⟨"§ 7, stk. 2", "9", 0⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 7, stk. 3", "7", 2⟩, ⟨"§ 7, stk. 4", "7", 2⟩, ⟨"§ 7, stk. 5", "7", 1⟩, ⟨"§ 7, stk. 5", "7", 2⟩, ⟨"§ 8, stk. 4", "5", 0⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 11, stk. 2", "12", 1⟩, ⟨"§ 12, stk. 3", "12", 1⟩, ⟨"§ 14, stk. 3", "18", 0⟩, ⟨"§ 15, stk. 2", "9", 1⟩, ⟨"§ 15, stk. 2", "12", 1⟩, ⟨"§ 15, stk. 2", "13", 1⟩, ⟨"§ 17, stk. 1", "5", 0⟩, ⟨"§ 17, stk. 1", "9", 0⟩, ⟨"§ 18, stk. 4", "18", 3⟩, ⟨"§ 18, stk. 5", "18", 3⟩, ⟨"§ 18, stk. 6", "18", 2⟩, ⟨"§ 19, stk. 1", "5", 0⟩, ⟨"§ 19, stk. 1", "9", 1⟩, ⟨"§ 19, stk. 1", "11", 0⟩, ⟨"§ 19, stk. 1", "15", 0⟩, ⟨"§ 19, stk. 2", "19", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250107905
