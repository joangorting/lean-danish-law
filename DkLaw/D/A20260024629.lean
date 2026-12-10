import DkLaw.Basic

namespace DkLaw.D.A20260024629
open DkLaw

def law : Law :=
  ⟨"A20260024629", "/eli/lta/2026/246", "LBKH",
   "Bekendtgørelse af lov om Det Centrale Virksomhedsregister", "CVR-loven",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"repealed", 0, []⟩ .leaf) "11" ⟨"active", 9, []⟩ (.node .leaf "11 a" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 5, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "15" ⟨"active", 2, []⟩ .leaf))) "16" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "16 a" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 9, []⟩ .leaf)) "18 a" ⟨"active", 4, []⟩ (.node (.node .leaf "18 b" ⟨"active", 2, []⟩ .leaf) "18 c" ⟨"active", 3, []⟩ (.node .leaf "18 d" ⟨"active", 2, []⟩ .leaf)))) "19" ⟨"active", 3, []⟩ (.node (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"repealed", 0, []⟩ (.node .leaf "22" ⟨"active", 6, []⟩ .leaf)) "23" ⟨"active", 2, []⟩ (.node (.node .leaf "24" ⟨"active", 3, []⟩ .leaf) "25" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4 a" ⟨"active", 3, []⟩ .leaf) "4 b" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 4, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"repealed", 0, []⟩ .leaf) "8" ⟨"repealed", 0, []⟩ (.node .leaf "9" ⟨"repealed", 0, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "5", 3⟩, ⟨"§ 1, stk. 2", "6", 0⟩, ⟨"§ 1, stk. 2", "12", 0⟩, ⟨"§ 2", "3", 0⟩, ⟨"§ 2", "4", 0⟩, ⟨"§ 2", "5", 0⟩, ⟨"§ 2", "6", 0⟩, ⟨"§ 2", "18", 0⟩, ⟨"§ 2", "19", 0⟩, ⟨"§ 5, stk. 2", "3", 0⟩, ⟨"§ 5, stk. 3", "3", 0⟩, ⟨"§ 5, stk. 4", "5", 2⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 11, stk. 4", "11", 1⟩, ⟨"§ 11, stk. 4", "11", 2⟩, ⟨"§ 11, stk. 5", "3", 0⟩, ⟨"§ 11, stk. 7", "11", 1⟩, ⟨"§ 11, stk. 8", "11", 1⟩, ⟨"§ 11, stk. 9", "11", 1⟩, ⟨"§ 11 a, stk. 1", "3", 0⟩, ⟨"§ 11 a, stk. 1", "11", 1⟩, ⟨"§ 11 a, stk. 2", "3", 0⟩, ⟨"§ 11 a, stk. 2", "11", 1⟩, ⟨"§ 11 a, stk. 3", "11 a", 1⟩, ⟨"§ 11 a, stk. 3", "11 a", 2⟩, ⟨"§ 12, stk. 1", "3", 0⟩, ⟨"§ 12, stk. 2", "3", 0⟩, ⟨"§ 13, stk. 1", "12", 0⟩, ⟨"§ 16, stk. 1", "3", 0⟩, ⟨"§ 16, stk. 2", "4", 0⟩, ⟨"§ 16 a", "11", 5⟩, ⟨"§ 18, stk. 1", "18 a", 0⟩, ⟨"§ 18, stk. 1", "18", 2⟩, ⟨"§ 18, stk. 1", "18", 3⟩, ⟨"§ 18, stk. 1", "18", 4⟩, ⟨"§ 18, stk. 1", "18", 5⟩, ⟨"§ 18, stk. 1", "18", 6⟩, ⟨"§ 18, stk. 1", "18", 7⟩, ⟨"§ 18, stk. 1", "18", 8⟩, ⟨"§ 18, stk. 3", "3", 0⟩, ⟨"§ 18, stk. 3", "11", 5⟩, ⟨"§ 18, stk. 4", "3", 0⟩, ⟨"§ 18, stk. 4", "11", 5⟩, ⟨"§ 18, stk. 5", "18", 4⟩, ⟨"§ 18, stk. 6", "3", 0⟩, ⟨"§ 18, stk. 6", "11", 5⟩, ⟨"§ 18, stk. 6", "18", 3⟩, ⟨"§ 18, stk. 6", "18", 4⟩, ⟨"§ 18, stk. 9", "18 a", 0⟩, ⟨"§ 18, stk. 9", "19", 3⟩, ⟨"§ 18, stk. 9", "18", 2⟩, ⟨"§ 18 a, stk. 3", "18 a", 1⟩, ⟨"§ 18 b, stk. 1", "18 a", 1⟩, ⟨"§ 18 d, stk. 2", "18 d", 1⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 19, stk. 3", "19", 1⟩, ⟨"§ 22, stk. 1", "16", 0⟩, ⟨"§ 22, stk. 2", "11 a", 1⟩, ⟨"§ 22, stk. 2", "11 a", 2⟩, ⟨"§ 22, stk. 3", "18 a", 1⟩, ⟨"§ 22, stk. 4", "19", 2⟩, ⟨"§ 22, stk. 4", "19", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20260024629
