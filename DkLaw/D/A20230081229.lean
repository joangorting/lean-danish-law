import DkLaw.Basic

namespace DkLaw.D.A20230081229
open DkLaw

def law : Law :=
  ⟨"A20230081229", "/eli/lta/2023/812", "LBKH",
   "Bekendtgørelse af lov om mark- og vejfred", "Mark- og vejfredsloven",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 4, []⟩ .leaf) "15" ⟨"active", 4, []⟩ .leaf) "15 a" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 3, []⟩ .leaf))) "17" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "18" ⟨"active", 3, []⟩ .leaf) "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node .leaf "20" ⟨"active", 1, []⟩ .leaf)) "21" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "22" ⟨"active", 2, []⟩ .leaf) "23" ⟨"active", 1, []⟩ .leaf) "24" ⟨"active", 1, []⟩ (.node .leaf "25" ⟨"active", 2, []⟩ .leaf)))) "26" ⟨"active", 5, []⟩ (.node (.node (.node (.node (.node .leaf "27" ⟨"active", 2, []⟩ .leaf) "28" ⟨"active", 3, []⟩ .leaf) "29" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 3, []⟩ .leaf)) "30" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "31" ⟨"active", 4, []⟩ .leaf) "32" ⟨"active", 1, []⟩ .leaf) "33" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))) "4 a" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "4 b" ⟨"active", 4, []⟩ .leaf) "4 c" ⟨"active", 1, []⟩ .leaf) "4 d" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 4, []⟩ .leaf)) "6" ⟨"active", 4, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4", "3", 1⟩, ⟨"§ 4 a", "3", 0⟩, ⟨"§ 4 a", "4", 0⟩, ⟨"§ 4 a", "4 b", 0⟩, ⟨"§ 4 a", "4 d", 0⟩, ⟨"§ 4 b, stk. 2", "4 b", 1⟩, ⟨"§ 4 b, stk. 3", "4 b", 2⟩, ⟨"§ 4 c", "4 b", 1⟩, ⟨"§ 4 d, stk. 2", "4 d", 1⟩, ⟨"§ 6, stk. 2", "9", 3⟩, ⟨"§ 7, stk. 1", "6", 4⟩, ⟨"§ 7, stk. 1", "18", 3⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 9, stk. 1", "12", 0⟩, ⟨"§ 10, stk. 1", "9", 1⟩, ⟨"§ 11, stk. 1", "5", 0⟩, ⟨"§ 11, stk. 3", "9", 0⟩, ⟨"§ 11, stk. 3", "10", 0⟩, ⟨"§ 12", "9", 0⟩, ⟨"§ 14, stk. 4", "6", 0⟩, ⟨"§ 14, stk. 4", "8", 0⟩, ⟨"§ 14, stk. 4", "9", 0⟩, ⟨"§ 14, stk. 4", "10", 0⟩, ⟨"§ 15, stk. 4", "15", 1⟩, ⟨"§ 15, stk. 4", "15", 2⟩, ⟨"§ 15 a", "15", 1⟩, ⟨"§ 15 a", "15", 2⟩, ⟨"§ 15 a", "15", 3⟩, ⟨"§ 18, stk. 1", "3", 1⟩, ⟨"§ 18, stk. 1", "21", 0⟩, ⟨"§ 18, stk. 3", "3", 1⟩, ⟨"§ 18, stk. 3", "18", 1⟩, ⟨"§ 18, stk. 3", "18", 2⟩, ⟨"§ 19, stk. 2", "9", 0⟩, ⟨"§ 19, stk. 2", "10", 1⟩, ⟨"§ 21, stk. 1", "18", 0⟩, ⟨"§ 21, stk. 4", "21", 1⟩, ⟨"§ 24", "23", 0⟩, ⟨"§ 26, stk. 4", "3", 1⟩, ⟨"§ 31, stk. 1", "7", 2⟩, ⟨"§ 31, stk. 2", "13", 0⟩, ⟨"§ 31, stk. 2", "16", 0⟩, ⟨"§ 31, stk. 2", "17", 0⟩, ⟨"§ 31, stk. 2", "16", 3⟩, ⟨"§ 31, stk. 3", "4 b", 2⟩, ⟨"§ 31, stk. 3", "4 b", 3⟩, ⟨"§ 31, stk. 3", "15", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20230081229
