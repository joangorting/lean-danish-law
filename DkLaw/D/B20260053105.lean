import DkLaw.Basic

namespace DkLaw.D.B20260053105
open DkLaw

def law : Law :=
  ⟨"B20260053105", "/eli/lta/2026/531", "BEKH",
   "Bekendtgørelse om efterlønsbevis og skattefri præmie m.v.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 24, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 3, stk. 1", "74 a", 1⟩, ⟨"§ 5, stk. 7", "5", 6⟩, ⟨"§ 5, stk. 8", "5", 6⟩, ⟨"§ 5, stk. 10", "5", 1⟩, ⟨"§ 5, stk. 10", "5", 4⟩, ⟨"§ 5, stk. 13", "5", 4⟩, ⟨"§ 5, stk. 16", "5", 10⟩, ⟨"§ 5, stk. 16", "5", 11⟩, ⟨"§ 5, stk. 16", "5", 12⟩, ⟨"§ 5, stk. 16", "5", 13⟩, ⟨"§ 5, stk. 16", "5", 14⟩, ⟨"§ 5, stk. 16", "5", 15⟩, ⟨"§ 5, stk. 17", "5", 9⟩, ⟨"§ 5, stk. 20", "5", 1⟩, ⟨"§ 5, stk. 20", "5", 2⟩, ⟨"§ 5, stk. 20", "5", 3⟩, ⟨"§ 6, stk. 2", "7", 1⟩, ⟨"§ 7, stk. 1", "5", 0⟩, ⟨"§ 13", "11", 0⟩, ⟨"§ 14, stk. 1", "8", 0⟩, ⟨"§ 14, stk. 2", "9", 0⟩, ⟨"§ 14, stk. 2", "12", 0⟩, ⟨"§ 14, stk. 3", "9", 0⟩, ⟨"§ 14, stk. 3", "12", 0⟩, ⟨"§ 15", "86", 12⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 3, stk. 1", "§ 74 a", "missing_para"⟩, ⟨"§ 15", "§ 86", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260053105
