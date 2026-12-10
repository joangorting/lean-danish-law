import DkLaw.Basic

namespace DkLaw.D.A20240023029
open DkLaw

def law : Law :=
  ⟨"A20240023029", "/eli/lta/2024/230", "LBKH",
   "Bekendtgørelse af lov om erhvervsfremme", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 7, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node (.node .leaf "12" ⟨"active", 5, []⟩ .leaf) "13" ⟨"active", 6, []⟩ .leaf)) "14" ⟨"active", 9, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 7, []⟩ .leaf) "16" ⟨"active", 4, []⟩ .leaf) "17" ⟨"active", 4, []⟩ (.node .leaf "18" ⟨"active", 4, []⟩ .leaf))) "19" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "20" ⟨"active", 3, []⟩ .leaf) "21" ⟨"active", 2, []⟩ (.node (.node .leaf "22" ⟨"active", 4, []⟩ .leaf) "22 a" ⟨"active", 9, []⟩ .leaf)) "23" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "24" ⟨"active", 4, []⟩ .leaf) "25" ⟨"active", 3, []⟩ .leaf) "26" ⟨"active", 1, []⟩ (.node .leaf "27" ⟨"active", 5, []⟩ .leaf)))) "28" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "29" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf) "30" ⟨"active", 1, []⟩ (.node (.node .leaf "31" ⟨"active", 1, []⟩ .leaf) "32" ⟨"active", 1, []⟩ .leaf)) "33" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "34" ⟨"active", 1, []⟩ .leaf) "35" ⟨"active", 1, []⟩ .leaf) "36" ⟨"active", 1, []⟩ (.node .leaf "37" ⟨"active", 1, []⟩ .leaf))) "38" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "39" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 4, []⟩ .leaf) "40" ⟨"active", 1, []⟩ (.node (.node .leaf "41" ⟨"active", 1, []⟩ .leaf) "42" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 5, []⟩ (.node .leaf "9" ⟨"active", 6, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 1", "4", 1⟩, ⟨"§ 5, stk. 1", "4", 4⟩, ⟨"§ 5, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 2", "4", 4⟩, ⟨"§ 6, stk. 1", "4", 1⟩, ⟨"§ 6, stk. 1", "4", 4⟩, ⟨"§ 8, stk. 4", "9", 4⟩, ⟨"§ 8, stk. 5", "9", 4⟩, ⟨"§ 9, stk. 1", "1", 0⟩, ⟨"§ 9, stk. 6", "9", 1⟩, ⟨"§ 11, stk. 3", "11", 4⟩, ⟨"§ 11, stk. 4", "11", 1⟩, ⟨"§ 11, stk. 4", "11", 2⟩, ⟨"§ 11, stk. 4", "11", 3⟩, ⟨"§ 12, stk. 1", "12", 2⟩, ⟨"§ 12, stk. 3", "12", 2⟩, ⟨"§ 14, stk. 2", "12", 0⟩, ⟨"§ 14, stk. 3", "9", 1⟩, ⟨"§ 14, stk. 8", "14", 1⟩, ⟨"§ 15, stk. 2", "9", 1⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 16, stk. 3", "18", 0⟩, ⟨"§ 16, stk. 3", "19", 0⟩, ⟨"§ 16, stk. 3", "20", 0⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 18, stk. 1", "16", 1⟩, ⟨"§ 18, stk. 1", "16", 3⟩, ⟨"§ 18, stk. 4", "18", 3⟩, ⟨"§ 19, stk. 1", "16", 1⟩, ⟨"§ 19, stk. 1", "16", 3⟩, ⟨"§ 19, stk. 3", "19", 1⟩, ⟨"§ 19, stk. 3", "19", 2⟩, ⟨"§ 20, stk. 1", "16", 1⟩, ⟨"§ 20, stk. 1", "16", 3⟩, ⟨"§ 20, stk. 2", "20", 1⟩, ⟨"§ 22, stk. 3", "22", 1⟩, ⟨"§ 22, stk. 4", "2", 1⟩, ⟨"§ 22 a, stk. 2", "22 a", 1⟩, ⟨"§ 22 a, stk. 4", "22 a", 1⟩, ⟨"§ 24, stk. 2", "10", 0⟩, ⟨"§ 24, stk. 2", "12", 0⟩, ⟨"§ 24, stk. 2", "13", 0⟩, ⟨"§ 27, stk. 2", "27", 1⟩, ⟨"§ 27, stk. 3", "27", 2⟩, ⟨"§ 28, stk. 1", "9", 1⟩, ⟨"§ 28, stk. 1", "12", 2⟩, ⟨"§ 28, stk. 2", "9", 5⟩, ⟨"§ 28, stk. 2", "9", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20240023029
