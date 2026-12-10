import DkLaw.Basic

namespace DkLaw.D.B20260103205
open DkLaw

def law : Law :=
  ⟨"B20260103205", "/eli/lta/2026/1032", "BEKH",
   "Bekendtgørelse om retssikkerhed og administration på det sociale område", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 6, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 6, []⟩ .leaf) "16" ⟨"active", 2, []⟩ (.node .leaf "17" ⟨"active", 2, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 8, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "2", 0⟩, ⟨"§ 1", "7", 0⟩, ⟨"§ 2, stk. 1", "10", 0⟩, ⟨"§ 2, stk. 1", "11", 0⟩, ⟨"§ 2, stk. 1", "11 a", 1⟩, ⟨"§ 2, stk. 1", "11 a", 2⟩, ⟨"§ 2, stk. 1", "11 a", 4⟩, ⟨"§ 2, stk. 1", "11 a", 5⟩, ⟨"§ 2, stk. 1", "11 a", 6⟩, ⟨"§ 2, stk. 1", "12", 0⟩, ⟨"§ 2, stk. 6", "13", 0⟩, ⟨"§ 2, stk. 8", "13", 0⟩, ⟨"§ 5", "3", 0⟩, ⟨"§ 5", "4", 0⟩, ⟨"§ 5", "10", 0⟩, ⟨"§ 5", "11", 1⟩, ⟨"§ 5", "11 a", 1⟩, ⟨"§ 5", "11 a", 2⟩, ⟨"§ 5", "11 a", 3⟩, ⟨"§ 5", "11 a", 4⟩, ⟨"§ 5", "11 a", 5⟩, ⟨"§ 5", "11 b", 0⟩, ⟨"§ 5", "11 c", 1⟩, ⟨"§ 5", "11", 0⟩, ⟨"§ 8, stk. 1", "8", 2⟩, ⟨"§ 8, stk. 1", "8", 3⟩, ⟨"§ 8, stk. 1", "8", 4⟩, ⟨"§ 9", "8", 0⟩, ⟨"§ 10", "8", 0⟩, ⟨"§ 10", "9", 0⟩, ⟨"§ 11, stk. 1", "13", 0⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 15, stk. 3", "15", 1⟩, ⟨"§ 15, stk. 3", "15", 2⟩, ⟨"§ 15, stk. 5", "15", 4⟩, ⟨"§ 15, stk. 6", "11", 4⟩, ⟨"§ 16, stk. 2", "16", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2, stk. 1", "§ 11 a", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 11 a", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 11 a", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 11 a", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 11 a", "missing_para"⟩, ⟨"§ 5", "§ 11 a", "missing_para"⟩, ⟨"§ 5", "§ 11 a", "missing_para"⟩, ⟨"§ 5", "§ 11 a", "missing_para"⟩, ⟨"§ 5", "§ 11 a", "missing_para"⟩, ⟨"§ 5", "§ 11 a", "missing_para"⟩, ⟨"§ 5", "§ 11 b", "missing_para"⟩, ⟨"§ 5", "§ 11 c", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260103205
