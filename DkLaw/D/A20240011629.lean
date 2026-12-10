import DkLaw.Basic

namespace DkLaw.D.A20240011629
open DkLaw

def law : Law :=
  ⟨"A20240011629", "/eli/lta/2024/116", "LBKH",
   "Bekendtgørelse af lov om havne", "Havneloven",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "1 a" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 10, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 4, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "14 a" ⟨"active", 3, []⟩ .leaf))) "14 b" ⟨"repealed", 0, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 4, []⟩ .leaf) "16" ⟨"active", 3, []⟩ (.node .leaf "17" ⟨"active", 2, []⟩ .leaf)) "17 a" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 4, []⟩ .leaf) "19" ⟨"active", 4, []⟩ (.node .leaf "2" ⟨"active", 3, []⟩ .leaf)))) "20" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 5, []⟩ .leaf) "22" ⟨"repealed", 0, []⟩ (.node .leaf "23" ⟨"active", 1, []⟩ .leaf)) "24" ⟨"active", 1, []⟩ (.node (.node .leaf "25" ⟨"active", 1, []⟩ .leaf) "26" ⟨"active", 1, []⟩ (.node .leaf "27" ⟨"active", 1, []⟩ .leaf))) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 4, []⟩ .leaf)) "6 a" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 5, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 16, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "3", 0⟩, ⟨"§ 1, stk. 2", "4", 0⟩, ⟨"§ 1, stk. 2", "15", 0⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 4", "8", 0⟩, ⟨"§ 6, stk. 4", "9", 0⟩, ⟨"§ 6 a, stk. 3", "6 a", 2⟩, ⟨"§ 7, stk. 5", "6", 1⟩, ⟨"§ 9, stk. 7", "9", 6⟩, ⟨"§ 9, stk. 8", "9", 7⟩, ⟨"§ 9, stk. 8", "9", 9⟩, ⟨"§ 9, stk. 9", "9", 7⟩, ⟨"§ 9, stk. 10", "9", 7⟩, ⟨"§ 9, stk. 10", "9", 6⟩, ⟨"§ 9, stk. 11", "9", 6⟩, ⟨"§ 10, stk. 5", "10", 4⟩, ⟨"§ 10, stk. 6", "10", 5⟩, ⟨"§ 10, stk. 6", "10", 7⟩, ⟨"§ 10, stk. 7", "10", 5⟩, ⟨"§ 10, stk. 8", "10", 5⟩, ⟨"§ 10, stk. 8", "10", 4⟩, ⟨"§ 10, stk. 9", "10", 4⟩, ⟨"§ 12, stk. 1", "7", 5⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 12, stk. 3", "12", 2⟩, ⟨"§ 13", "12", 0⟩, ⟨"§ 13", "12", 2⟩, ⟨"§ 14, stk. 2", "12", 0⟩, ⟨"§ 14, stk. 2", "13", 0⟩, ⟨"§ 16, stk. 1", "16", 2⟩, ⟨"§ 16, stk. 1", "16", 3⟩, ⟨"§ 18, stk. 1", "3", 0⟩, ⟨"§ 18, stk. 1", "4", 0⟩, ⟨"§ 19, stk. 1", "26", 0⟩, ⟨"§ 19, stk. 4", "2", 1⟩, ⟨"§ 20, stk. 1", "9", 5⟩, ⟨"§ 20, stk. 1", "9", 6⟩, ⟨"§ 20, stk. 2", "7", 3⟩, ⟨"§ 20, stk. 2", "8", 2⟩, ⟨"§ 20, stk. 2", "9", 5⟩, ⟨"§ 20, stk. 2", "9", 6⟩, ⟨"§ 21, stk. 2", "21", 1⟩, ⟨"§ 21, stk. 3", "21", 2⟩, ⟨"§ 21, stk. 4", "5", 0⟩, ⟨"§ 21, stk. 4", "21", 2⟩, ⟨"§ 21, stk. 4", "21", 3⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 20, stk. 2", "§ 8, stk. 2", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20240011629
