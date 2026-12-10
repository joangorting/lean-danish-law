import DkLaw.Basic

namespace DkLaw.D.B20250102805
open DkLaw

def law : Law :=
  ⟨"B20250102805", "/eli/lta/2025/1028", "BEKH",
   "Bekendtgørelse om forretningsorden for Radio- og tv-nævnet", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 7, []⟩ (.node (.node .leaf "12" ⟨"active", 6, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 8, []⟩ .leaf) "19" ⟨"active", 7, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 3, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "23" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 4", "50", 1⟩, ⟨"§ 1, stk. 5", "12", 5⟩, ⟨"§ 1, stk. 5", "12", 6⟩, ⟨"§ 1, stk. 5", "1", 4⟩, ⟨"§ 9, stk. 2", "50", 1⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 10, stk. 4", "10", 3⟩, ⟨"§ 12, stk. 2", "50", 1⟩, ⟨"§ 12, stk. 6", "50", 1⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 18, stk. 3", "17", 0⟩, ⟨"§ 18, stk. 3", "18", 1⟩, ⟨"§ 18, stk. 3", "18", 2⟩, ⟨"§ 18, stk. 4", "18", 1⟩, ⟨"§ 18, stk. 5", "17", 0⟩, ⟨"§ 18, stk. 5", "18", 1⟩, ⟨"§ 18, stk. 5", "18", 4⟩, ⟨"§ 19, stk. 4", "19", 3⟩, ⟨"§ 19, stk. 5", "19", 4⟩, ⟨"§ 19, stk. 7", "19", 1⟩, ⟨"§ 19, stk. 7", "19", 2⟩, ⟨"§ 20", "18", 0⟩, ⟨"§ 20", "19", 0⟩, ⟨"§ 20", "17", 0⟩, ⟨"§ 20", "18", 1⟩, ⟨"§ 20", "18", 2⟩, ⟨"§ 20", "18", 3⟩, ⟨"§ 20", "18", 4⟩, ⟨"§ 20", "18", 5⟩, ⟨"§ 20", "19", 5⟩, ⟨"§ 21, stk. 2", "21", 1⟩, ⟨"§ 21, stk. 3", "18", 0⟩, ⟨"§ 21, stk. 3", "19", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1, stk. 4", "§ 50", "missing_para"⟩, ⟨"§ 9, stk. 2", "§ 50", "missing_para"⟩, ⟨"§ 12, stk. 2", "§ 50", "missing_para"⟩, ⟨"§ 12, stk. 6", "§ 50", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250102805
