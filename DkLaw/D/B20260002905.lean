import DkLaw.Basic

namespace DkLaw.D.B20260002905
open DkLaw

def law : Law :=
  ⟨"B20260002905", "/eli/lta/2026/29", "BEKH",
   "Bekendtgørelse om kravene til a-kassernes sagsbehandling og afgørelser", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 4, []⟩ .leaf)) "12" ⟨"active", 4, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 2, []⟩ .leaf)) "15" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 4, []⟩ .leaf)) "19" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf))) "21" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 6, []⟩ (.node .leaf "24" ⟨"active", 2, []⟩ .leaf)) "25" ⟨"active", 2, []⟩ (.node (.node .leaf "26" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 2", "4", 0⟩, ⟨"§ 7", "4", 0⟩, ⟨"§ 8, stk. 1", "4", 0⟩, ⟨"§ 8, stk. 2", "23", 0⟩, ⟨"§ 8, stk. 2", "25", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 11, stk. 2", "11", 3⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 20, stk. 2", "20", 1⟩, ⟨"§ 21, stk. 2", "7", 0⟩, ⟨"§ 22", "4", 0⟩, ⟨"§ 22", "8", 0⟩, ⟨"§ 24, stk. 1", "25", 0⟩, ⟨"§ 25, stk. 1", "24", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260002905
