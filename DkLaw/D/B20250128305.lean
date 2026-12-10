import DkLaw.Basic

namespace DkLaw.D.B20250128305
open DkLaw

def law : Law :=
  ⟨"B20250128305", "/eli/lta/2025/1283", "BEKH",
   "Bekendtgørelse om forurening og gener fra ombygning af Aarhus H", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 3, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 5, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "5", 0⟩, ⟨"§ 3", "1", 0⟩, ⟨"§ 4, stk. 3", "8", 0⟩, ⟨"§ 4, stk. 4", "4", 3⟩, ⟨"§ 7", "4", 2⟩, ⟨"§ 7", "5", 0⟩, ⟨"§ 8", "4", 1⟩, ⟨"§ 8", "4", 2⟩, ⟨"§ 9", "4", 3⟩, ⟨"§ 10", "4", 3⟩, ⟨"§ 10", "4", 4⟩, ⟨"§ 11, stk. 1", "4", 3⟩, ⟨"§ 11, stk. 1", "4", 4⟩, ⟨"§ 11, stk. 1", "10", 0⟩, ⟨"§ 11, stk. 2", "10", 0⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 11, stk. 3", "11", 2⟩, ⟨"§ 12, stk. 2", "10", 0⟩, ⟨"§ 12, stk. 2", "11", 0⟩, ⟨"§ 12, stk. 3", "12", 2⟩, ⟨"§ 13", "4", 3⟩, ⟨"§ 13", "4", 4⟩, ⟨"§ 14", "11", 2⟩, ⟨"§ 15", "13", 0⟩, ⟨"§ 15", "14", 0⟩, ⟨"§ 16, stk. 1", "13", 0⟩, ⟨"§ 16, stk. 1", "15", 0⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 16, stk. 3", "16", 1⟩, ⟨"§ 18, stk. 1", "4", 4⟩, ⟨"§ 18, stk. 1", "11", 1⟩, ⟨"§ 18, stk. 1", "11", 3⟩, ⟨"§ 18, stk. 1", "12", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250128305
