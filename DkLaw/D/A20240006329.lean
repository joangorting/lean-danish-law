import DkLaw.Basic

namespace DkLaw.D.A20240006329
open DkLaw

def law : Law :=
  ⟨"A20240006329", "/eli/lta/2024/63", "LBKH",
   "Bekendtgørelse af lov om dyreforsøg", "Dyreforsøgsloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 8, []⟩ .leaf) "1 a" ⟨"active", 2, []⟩ (.node .leaf "1 b" ⟨"active", 1, []⟩ .leaf)) "1 c" ⟨"active", 4, []⟩ (.node (.node .leaf "10" ⟨"active", 6, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf))) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 4, []⟩ (.node .leaf "15 a" ⟨"active", 3, []⟩ .leaf)) "15 b" ⟨"active", 1, []⟩ (.node (.node .leaf "15 c" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 3, []⟩ (.node .leaf "17" ⟨"active", 2, []⟩ .leaf)))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node .leaf "20" ⟨"active", 3, [3]⟩ .leaf)) "21" ⟨"active", 1, []⟩ (.node (.node .leaf "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 8, []⟩ .leaf))) "3 a" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "4 a" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 4, []⟩ (.node (.node .leaf "7" ⟨"active", 5, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 7", "1", 1⟩, ⟨"§ 1 c, stk. 2", "1 c", 1⟩, ⟨"§ 1 c, stk. 4", "1 c", 3⟩, ⟨"§ 3, stk. 4", "3", 2⟩, ⟨"§ 3, stk. 7", "3", 1⟩, ⟨"§ 3, stk. 7", "3", 5⟩, ⟨"§ 3, stk. 7", "3", 6⟩, ⟨"§ 9, stk. 1", "2", 3⟩, ⟨"§ 15, stk. 1", "1", 0⟩, ⟨"§ 15, stk. 3", "15", 1⟩, ⟨"§ 15, stk. 4", "15", 1⟩, ⟨"§ 16, stk. 1", "1", 1⟩, ⟨"§ 16, stk. 1", "4", 0⟩, ⟨"§ 16, stk. 1", "5", 0⟩, ⟨"§ 16, stk. 1", "7", 0⟩, ⟨"§ 16, stk. 1", "8", 2⟩, ⟨"§ 16, stk. 1", "8", 3⟩, ⟨"§ 16, stk. 1", "9", 2⟩, ⟨"§ 16, stk. 1", "11", 2⟩, ⟨"§ 16, stk. 1", "12", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20240006329
