import DkLaw.Basic

namespace DkLaw.D.A20250031929
open DkLaw

def law : Law :=
  ⟨"A20250031929", "/eli/lta/2025/319", "LBKH",
   "Bekendtgørelse af lov om scenekunst", "Scenekunstloven",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 2, []⟩ .leaf) "14 a" ⟨"active", 1, []⟩ (.node (.node .leaf "14 b" ⟨"active", 1, []⟩ .leaf) "14 c" ⟨"repealed", 0, []⟩ .leaf)) "14 d" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "14 e" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 6, []⟩ .leaf) "15 a" ⟨"active", 3, []⟩ (.node .leaf "15 b" ⟨"active", 2, []⟩ .leaf))) "15 c" ⟨"active", 5, []⟩ (.node (.node (.node (.node .leaf "15 d" ⟨"active", 4, []⟩ .leaf) "16" ⟨"repealed", 0, []⟩ .leaf) "16 a" ⟨"active", 2, []⟩ (.node (.node .leaf "16 b" ⟨"active", 4, []⟩ .leaf) "17" ⟨"repealed", 0, []⟩ .leaf)) "18" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "19 a" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 5, []⟩ (.node .leaf "20" ⟨"repealed", 0, []⟩ .leaf)))) "21" ⟨"repealed", 0, []⟩ (.node (.node (.node (.node (.node .leaf "22" ⟨"repealed", 0, []⟩ .leaf) "23" ⟨"repealed", 0, []⟩ .leaf) "24" ⟨"active", 4, []⟩ (.node (.node .leaf "25" ⟨"active", 2, []⟩ .leaf) "26" ⟨"repealed", 0, []⟩ .leaf)) "27" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "28" ⟨"repealed", 0, []⟩ .leaf) "29" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 9, []⟩ (.node .leaf "30" ⟨"active", 2, []⟩ .leaf))) "31" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "31 a" ⟨"active", 4, []⟩ .leaf) "31 b" ⟨"repealed", 0, []⟩ .leaf) "32" ⟨"active", 1, []⟩ (.node .leaf "33" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 6, []⟩ (.node (.node (.node .leaf "4 a" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 1, []⟩ (.node .leaf "7" ⟨"repealed", 0, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 7", "3", 2⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 6", "5", 0⟩, ⟨"§ 15, stk. 4", "15", 3⟩, ⟨"§ 15 a, stk. 1", "15", 3⟩, ⟨"§ 15 a, stk. 2", "15 a", 1⟩, ⟨"§ 15 b, stk. 2", "15 b", 1⟩, ⟨"§ 15 c, stk. 2", "15 c", 1⟩, ⟨"§ 15 c, stk. 3", "15 c", 1⟩, ⟨"§ 15 c, stk. 4", "15 c", 2⟩, ⟨"§ 15 d, stk. 2", "15 a", 0⟩, ⟨"§ 15 d, stk. 2", "15 b", 0⟩, ⟨"§ 15 d, stk. 3", "15 d", 2⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 19 a", "15 a", 2⟩, ⟨"§ 19 a", "16 b", 3⟩, ⟨"§ 24, stk. 2", "24", 1⟩, ⟨"§ 30, stk. 2", "30", 1⟩, ⟨"§ 31, stk. 1", "5", 0⟩, ⟨"§ 31, stk. 1", "14", 0⟩, ⟨"§ 32", "5", 0⟩, ⟨"§ 32", "24", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20250031929
