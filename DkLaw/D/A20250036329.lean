import DkLaw.Basic

namespace DkLaw.D.A20250036329
open DkLaw

def law : Law :=
  ⟨"A20250036329", "/eli/lta/2025/363", "LBKH",
   "Bekendtgørelse af lov om afgift af affald og råstoffer (affalds- og råstofafgiftsloven)", "Affalds- og råstofafgiftsloven",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 6, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "12 a" ⟨"repealed", 0, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 6, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"repealed", 0, []⟩ .leaf))) "18" ⟨"repealed", 0, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "2 a" ⟨"active", 1, []⟩ (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"repealed", 0, []⟩ .leaf)) "22" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "24" ⟨"active", 4, []⟩ .leaf) "25" ⟨"active", 5, []⟩ (.node .leaf "26" ⟨"active", 3, []⟩ .leaf)))) "27" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "28" ⟨"active", 5, []⟩ .leaf) "29" ⟨"repealed", 0, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node (.node .leaf "30" ⟨"active", 2, []⟩ .leaf) "31" ⟨"active", 1, []⟩ .leaf)) "32" ⟨"repealed", 0, []⟩ (.node (.node (.node .leaf "32 a" ⟨"repealed", 0, []⟩ .leaf) "32 b" ⟨"repealed", 0, []⟩ .leaf) "33" ⟨"active", 4, []⟩ (.node .leaf "34" ⟨"active", 1, []⟩ .leaf))) "35" ⟨"repealed", 0, []⟩ (.node (.node (.node (.node .leaf "36" ⟨"active", 1, []⟩ .leaf) "37" ⟨"repealed", 0, []⟩ .leaf) "38" ⟨"repealed", 0, []⟩ (.node (.node .leaf "39" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"repealed", 0, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "2", 2⟩, ⟨"§ 3, stk. 2", "2", 2⟩, ⟨"§ 4, stk. 1", "1", 1⟩, ⟨"§ 4, stk. 1", "2", 1⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 3", "4", 2⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 7", "5", 1⟩, ⟨"§ 7", "5", 2⟩, ⟨"§ 9, stk. 2", "11", 5⟩, ⟨"§ 9, stk. 2", "9", 2⟩, ⟨"§ 12, stk. 1", "11", 0⟩, ⟨"§ 12, stk. 2", "11", 1⟩, ⟨"§ 14, stk. 3", "5", 2⟩, ⟨"§ 14, stk. 5", "9", 2⟩, ⟨"§ 14, stk. 6", "9", 2⟩, ⟨"§ 19", "16", 0⟩, ⟨"§ 24, stk. 2", "24", 1⟩, ⟨"§ 25, stk. 5", "25", 1⟩, ⟨"§ 26, stk. 2", "26", 1⟩, ⟨"§ 26, stk. 3", "25", 3⟩, ⟨"§ 26, stk. 3", "25", 5⟩, ⟨"§ 27", "25", 0⟩, ⟨"§ 27", "26", 0⟩, ⟨"§ 28, stk. 2", "26", 1⟩, ⟨"§ 28, stk. 4", "26", 1⟩, ⟨"§ 28, stk. 5", "26", 1⟩, ⟨"§ 31", "5", 0⟩, ⟨"§ 31", "12", 0⟩, ⟨"§ 31", "5", 3⟩, ⟨"§ 31", "7", 0⟩, ⟨"§ 33, stk. 1", "4", 1⟩, ⟨"§ 33, stk. 1", "11", 0⟩, ⟨"§ 33, stk. 1", "14", 0⟩, ⟨"§ 33, stk. 1", "15", 0⟩, ⟨"§ 33, stk. 1", "19", 0⟩, ⟨"§ 33, stk. 1", "25", 2⟩, ⟨"§ 33, stk. 1", "27", 0⟩, ⟨"§ 33, stk. 1", "28", 0⟩, ⟨"§ 33, stk. 1", "20", 0⟩, ⟨"§ 33, stk. 1", "6", 0⟩, ⟨"§ 33, stk. 1", "7", 0⟩, ⟨"§ 33, stk. 1", "10", 3⟩, ⟨"§ 33, stk. 1", "12", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20250036329
