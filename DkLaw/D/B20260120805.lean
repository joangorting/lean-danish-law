import DkLaw.Basic

namespace DkLaw.D.B20260120805
open DkLaw

def law : Law :=
  ⟨"B20260120805", "/eli/lta/2026/1208", "BEKH",
   "Bekendtgørelse om storaktionærer", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 6, []⟩ .leaf)) "14" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 4, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 4, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf))) "19" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 4, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 2, []⟩ (.node (.node .leaf "3" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 4", "11", 2⟩, ⟨"§ 2, stk. 4", "12", 2⟩, ⟨"§ 2, stk. 4", "13", 1⟩, ⟨"§ 2, stk. 4", "11", 1⟩, ⟨"§ 2, stk. 4", "12", 1⟩, ⟨"§ 3, stk. 4", "15", 0⟩, ⟨"§ 4, stk. 2", "2", 2⟩, ⟨"§ 6, stk. 1", "2", 3⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 9", "38", 1⟩, ⟨"§ 10", "2", 2⟩, ⟨"§ 11, stk. 1", "13", 0⟩, ⟨"§ 11, stk. 2", "2", 2⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 12, stk. 1", "13", 0⟩, ⟨"§ 12, stk. 2", "2", 2⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 13, stk. 1", "11", 1⟩, ⟨"§ 13, stk. 1", "12", 1⟩, ⟨"§ 13, stk. 2", "11", 1⟩, ⟨"§ 13, stk. 2", "12", 1⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 13, stk. 3", "13", 2⟩, ⟨"§ 13, stk. 4", "11", 0⟩, ⟨"§ 13, stk. 4", "12", 0⟩, ⟨"§ 14, stk. 3", "6", 2⟩, ⟨"§ 14, stk. 3", "13", 2⟩, ⟨"§ 14, stk. 3", "13", 5⟩, ⟨"§ 14, stk. 3", "17", 3⟩, ⟨"§ 15, stk. 4", "15", 1⟩, ⟨"§ 17, stk. 1", "11", 1⟩, ⟨"§ 17, stk. 1", "12", 1⟩, ⟨"§ 17, stk. 2", "11", 0⟩, ⟨"§ 17, stk. 2", "12", 0⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 17, stk. 3", "13", 2⟩, ⟨"§ 17, stk. 4", "13", 5⟩, ⟨"§ 20, stk. 1", "13", 3⟩, ⟨"§ 20, stk. 1", "15", 0⟩, ⟨"§ 20, stk. 1", "16", 0⟩, ⟨"§ 20, stk. 1", "17", 3⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 9", "§ 38", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260120805
