import DkLaw.Basic

namespace DkLaw.D.B20260081905
open DkLaw

def law : Law :=
  ⟨"B20260081905", "/eli/lta/2026/819", "BEKH",
   "Bekendtgørelse om administration af tilskud fra puljer under Styrelsen for International Rekruttering og Integrations område", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 5, []⟩ .leaf) "11" ⟨"active", 6, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 5, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "20" ⟨"active", 3, []⟩ (.node .leaf "21" ⟨"active", 2, []⟩ .leaf)) "22" ⟨"active", 2, []⟩ (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "24" ⟨"active", 2, []⟩ (.node .leaf "25" ⟨"active", 1, []⟩ .leaf)))) "26" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "27" ⟨"active", 4, []⟩ .leaf) "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 3, []⟩ .leaf)) "30" ⟨"active", 2, []⟩ (.node (.node .leaf "31" ⟨"active", 2, []⟩ .leaf) "32" ⟨"active", 1, []⟩ (.node .leaf "33" ⟨"active", 1, []⟩ .leaf))) "34" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "35" ⟨"active", 1, []⟩ .leaf) "36" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 5, []⟩ (.node .leaf "5" ⟨"active", 4, []⟩ .leaf)) "6" ⟨"active", 4, []⟩ (.node (.node .leaf "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "11", 5⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 3, stk. 1", "33", 0⟩, ⟨"§ 4, stk. 3", "31", 2⟩, ⟨"§ 4, stk. 3", "33", 0⟩, ⟨"§ 4, stk. 4", "4", 3⟩, ⟨"§ 6, stk. 2", "20", 2⟩, ⟨"§ 6, stk. 2", "33", 0⟩, ⟨"§ 9, stk. 2", "20", 2⟩, ⟨"§ 10, stk. 2", "31", 2⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 10, stk. 3", "10", 2⟩, ⟨"§ 10, stk. 4", "2", 1⟩, ⟨"§ 10, stk. 4", "33", 0⟩, ⟨"§ 11, stk. 3", "33", 0⟩, ⟨"§ 11, stk. 6", "6", 2⟩, ⟨"§ 14, stk. 3", "2", 1⟩, ⟨"§ 14, stk. 3", "33", 0⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 19, stk. 5", "8", 0⟩, ⟨"§ 20, stk. 2", "21", 0⟩, ⟨"§ 20, stk. 2", "28", 0⟩, ⟨"§ 20, stk. 3", "2", 1⟩, ⟨"§ 20, stk. 3", "21", 0⟩, ⟨"§ 20, stk. 3", "28", 0⟩, ⟨"§ 22, stk. 1", "23", 0⟩, ⟨"§ 22, stk. 1", "28", 0⟩, ⟨"§ 27, stk. 2", "24", 0⟩, ⟨"§ 27, stk. 3", "24", 1⟩, ⟨"§ 28", "21", 0⟩, ⟨"§ 29, stk. 1", "9", 0⟩, ⟨"§ 29, stk. 2", "29", 1⟩, ⟨"§ 30, stk. 1", "33", 0⟩, ⟨"§ 30, stk. 2", "33", 0⟩, ⟨"§ 31, stk. 1", "2", 3⟩, ⟨"§ 31, stk. 1", "3", 0⟩, ⟨"§ 31, stk. 1", "4", 3⟩, ⟨"§ 31, stk. 1", "6", 1⟩, ⟨"§ 31, stk. 1", "6", 3⟩, ⟨"§ 31, stk. 1", "6", 4⟩, ⟨"§ 31, stk. 1", "8", 2⟩, ⟨"§ 31, stk. 1", "9", 1⟩, ⟨"§ 31, stk. 1", "9", 2⟩, ⟨"§ 31, stk. 1", "10", 0⟩, ⟨"§ 31, stk. 1", "11", 6⟩, ⟨"§ 32", "3", 0⟩, ⟨"§ 32", "6", 1⟩, ⟨"§ 32", "10", 0⟩, ⟨"§ 33", "3", 1⟩, ⟨"§ 33", "4", 3⟩, ⟨"§ 33", "6", 2⟩, ⟨"§ 33", "7", 3⟩, ⟨"§ 33", "7", 4⟩, ⟨"§ 33", "10", 4⟩, ⟨"§ 33", "11", 3⟩, ⟨"§ 33", "14", 3⟩, ⟨"§ 33", "30", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260081905
