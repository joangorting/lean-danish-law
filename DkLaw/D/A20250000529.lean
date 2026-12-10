import DkLaw.Basic

namespace DkLaw.D.A20250000529
open DkLaw

def law : Law :=
  ⟨"A20250000529", "/eli/lta/2025/5", "LBKH",
   "Bekendtgørelse af lov om ligestilling af kvinder og mænd", "Ligestillingsloven",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "1 a" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "10 a" ⟨"active", 4, []⟩ .leaf)) "11" ⟨"active", 7, []⟩ (.node (.node .leaf "12" ⟨"active", 6, []⟩ .leaf) "13" ⟨"active", 4, []⟩ (.node .leaf "14" ⟨"active", 1, []⟩ .leaf))) "15" ⟨"repealed", 0, []⟩ (.node (.node (.node (.node .leaf "16" ⟨"repealed", 0, []⟩ .leaf) "17" ⟨"repealed", 0, []⟩ .leaf) "2" ⟨"active", 5, []⟩ (.node .leaf "2 a" ⟨"active", 3, []⟩ .leaf)) "2 b" ⟨"active", 1, []⟩ (.node (.node .leaf "24" ⟨"active", 2, []⟩ .leaf) "25" ⟨"active", 1, []⟩ (.node .leaf "26" ⟨"active", 1, []⟩ .leaf)))) "27" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "3 a" ⟨"active", 5, []⟩ .leaf)) "3 b" ⟨"active", 2, []⟩ (.node (.node .leaf "3 c" ⟨"active", 1, []⟩ .leaf) "3 d" ⟨"active", 2, []⟩ (.node .leaf "30" ⟨"active", 1, []⟩ .leaf))) "31" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "4 a" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"repealed", 0, []⟩ .leaf)) "6" ⟨"repealed", 0, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3 a, stk. 1", "2", 0⟩, ⟨"§ 3 a, stk. 2", "2", 0⟩, ⟨"§ 3 a, stk. 3", "2", 0⟩, ⟨"§ 3 b, stk. 1", "2", 0⟩, ⟨"§ 3 b, stk. 1", "2 a", 0⟩, ⟨"§ 3 c", "2", 0⟩, ⟨"§ 3 c", "2 a", 0⟩, ⟨"§ 3 c", "2 b", 0⟩, ⟨"§ 3 d, stk. 1", "2", 0⟩, ⟨"§ 3 d, stk. 1", "2 b", 0⟩, ⟨"§ 3 d, stk. 2", "4 a", 1⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 10, stk. 1", "8", 1⟩, ⟨"§ 10, stk. 2", "8", 1⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 11, stk. 3", "11", 1⟩, ⟨"§ 11, stk. 4", "11", 1⟩, ⟨"§ 11, stk. 4", "11", 2⟩, ⟨"§ 11, stk. 5", "11", 1⟩, ⟨"§ 11, stk. 5", "11", 2⟩, ⟨"§ 11, stk. 6", "11", 1⟩, ⟨"§ 11, stk. 6", "11", 2⟩, ⟨"§ 11, stk. 6", "11", 3⟩, ⟨"§ 11, stk. 6", "11", 4⟩, ⟨"§ 11, stk. 7", "11", 1⟩, ⟨"§ 11, stk. 7", "11", 2⟩, ⟨"§ 11, stk. 7", "11", 4⟩, ⟨"§ 12, stk. 1", "11", 0⟩, ⟨"§ 12, stk. 2", "11", 0⟩, ⟨"§ 12, stk. 3", "11", 0⟩, ⟨"§ 13, stk. 1", "11", 6⟩, ⟨"§ 13, stk. 2", "11", 1⟩, ⟨"§ 13, stk. 3", "11", 1⟩, ⟨"§ 13, stk. 4", "13", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20250000529
