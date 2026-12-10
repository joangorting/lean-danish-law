import DkLaw.Basic

namespace DkLaw.D.B20250076905
open DkLaw

def law : Law :=
  ⟨"B20250076905", "/eli/lta/2025/769", "BEKH",
   "Bekendtgørelse om opgørelse af beskæftigelseskrav og beregning af barselsdagpenge m.v.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node (.node .leaf "12" ⟨"active", 3, []⟩ .leaf) "13" ⟨"active", 5, []⟩ .leaf)) "14" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "23" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 6, []⟩ .leaf) "7" ⟨"active", 4, []⟩ (.node (.node .leaf "8" ⟨"active", 8, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "3", 0⟩, ⟨"§ 3, stk. 2", "4", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 1", "4", 1⟩, ⟨"§ 5, stk. 1", "4", 2⟩, ⟨"§ 5, stk. 1", "4", 3⟩, ⟨"§ 7, stk. 1", "6", 1⟩, ⟨"§ 7, stk. 2", "6", 1⟩, ⟨"§ 7, stk. 3", "6", 6⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 7, stk. 3", "7", 2⟩, ⟨"§ 7, stk. 4", "6", 4⟩, ⟨"§ 8, stk. 1", "8", 8⟩, ⟨"§ 8, stk. 3", "4", 0⟩, ⟨"§ 8, stk. 8", "8", 1⟩, ⟨"§ 11, stk. 3", "8", 0⟩, ⟨"§ 12, stk. 1", "8", 0⟩, ⟨"§ 12, stk. 3", "12", 1⟩, ⟨"§ 12, stk. 3", "12", 2⟩, ⟨"§ 14, stk. 2", "11", 1⟩, ⟨"§ 14, stk. 2", "11", 3⟩, ⟨"§ 14, stk. 2", "12", 1⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 14, stk. 3", "11", 1⟩, ⟨"§ 14, stk. 3", "11", 3⟩, ⟨"§ 14, stk. 3", "12", 1⟩, ⟨"§ 14, stk. 3", "14", 1⟩, ⟨"§ 21, stk. 1", "8", 0⟩, ⟨"§ 21, stk. 1", "9", 0⟩, ⟨"§ 22", "21", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250076905
