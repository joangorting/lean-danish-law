import DkLaw.Basic

namespace DkLaw.D.A20250035229
open DkLaw

def law : Law :=
  ⟨"A20250035229", "/eli/lta/2025/352", "LBKH",
   "Bekendtgørelse af lov om afgift af spildevand", "Spildevandsafgiftsloven",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"repealed", 0, []⟩ (.node .leaf "12" ⟨"active", 4, []⟩ .leaf)) "13" ⟨"active", 5, []⟩ (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 3, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "16 a" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 4, []⟩ (.node .leaf "19" ⟨"active", 1, []⟩ .leaf)) "2" ⟨"active", 3, []⟩ (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 4, []⟩ (.node .leaf "22" ⟨"active", 1, []⟩ .leaf)))) "23" ⟨"repealed", 0, []⟩ (.node (.node (.node (.node .leaf "23 a" ⟨"repealed", 0, []⟩ .leaf) "24" ⟨"active", 2, []⟩ (.node .leaf "25" ⟨"repealed", 0, []⟩ .leaf)) "26" ⟨"repealed", 0, []⟩ (.node (.node .leaf "27" ⟨"repealed", 0, []⟩ .leaf) "28" ⟨"active", 1, []⟩ (.node .leaf "29" ⟨"active", 5, []⟩ .leaf))) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "30" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 4, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 10, []⟩ .leaf) "8" ⟨"active", 5, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 4, stk. 1", "2", 1⟩, ⟨"§ 4, stk. 2", "2", 2⟩, ⟨"§ 4, stk. 3", "8", 5⟩, ⟨"§ 4, stk. 3", "10", 3⟩, ⟨"§ 7, stk. 1", "2", 2⟩, ⟨"§ 7, stk. 2", "7", 3⟩, ⟨"§ 7, stk. 2", "7", 4⟩, ⟨"§ 7, stk. 2", "7", 5⟩, ⟨"§ 7, stk. 2", "7", 6⟩, ⟨"§ 7, stk. 3", "2", 2⟩, ⟨"§ 7, stk. 7", "2", 1⟩, ⟨"§ 7, stk. 8", "7", 7⟩, ⟨"§ 8, stk. 1", "8", 2⟩, ⟨"§ 8, stk. 4", "8", 2⟩, ⟨"§ 8, stk. 5", "2", 0⟩, ⟨"§ 9, stk. 2", "2", 1⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 10, stk. 4", "10", 1⟩, ⟨"§ 12, stk. 1", "10", 0⟩, ⟨"§ 12, stk. 1", "2", 1⟩, ⟨"§ 12, stk. 1", "12", 4⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 12, stk. 3", "10", 0⟩, ⟨"§ 12, stk. 4", "2", 1⟩, ⟨"§ 12, stk. 4", "10", 1⟩, ⟨"§ 12, stk. 4", "12", 1⟩, ⟨"§ 13, stk. 5", "13", 3⟩, ⟨"§ 14, stk. 2", "8", 5⟩, ⟨"§ 14, stk. 2", "10", 3⟩, ⟨"§ 15, stk. 1", "10", 0⟩, ⟨"§ 15, stk. 2", "2", 2⟩, ⟨"§ 15, stk. 3", "15", 2⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 16 a", "4", 2⟩, ⟨"§ 16 a", "14", 0⟩, ⟨"§ 18, stk. 3", "18", 1⟩, ⟨"§ 18, stk. 4", "15", 2⟩, ⟨"§ 21, stk. 1", "4", 1⟩, ⟨"§ 21, stk. 1", "4", 2⟩, ⟨"§ 21, stk. 1", "4", 3⟩, ⟨"§ 21, stk. 1", "12", 1⟩, ⟨"§ 21, stk. 1", "12", 4⟩, ⟨"§ 21, stk. 1", "13", 1⟩, ⟨"§ 21, stk. 1", "13", 2⟩, ⟨"§ 21, stk. 1", "13", 3⟩, ⟨"§ 21, stk. 1", "16 a", 0⟩, ⟨"§ 21, stk. 1", "18", 2⟩, ⟨"§ 21, stk. 1", "18", 3⟩, ⟨"§ 21, stk. 1", "18", 4⟩, ⟨"§ 28", "4", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20250035229
