import DkLaw.Basic

namespace DkLaw.D.B20250076805
open DkLaw

def law : Law :=
  ⟨"B20250076805", "/eli/lta/2025/768", "BEKH",
   "Bekendtgørelse om opgørelse af beskæftigelseskrav og beregning af sygedagpenge m.v.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 4, []⟩ .leaf)) "12" ⟨"active", 5, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "16" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 2, []⟩ (.node .leaf "19" ⟨"active", 1, []⟩ .leaf)) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node .leaf "22" ⟨"active", 1, []⟩ .leaf)))) "23" ⟨"active", 5, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 4, []⟩ .leaf) "25" ⟨"active", 2, []⟩ (.node .leaf "26" ⟨"active", 4, []⟩ .leaf)) "27" ⟨"active", 3, []⟩ (.node (.node .leaf "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 6, []⟩ (.node .leaf "3" ⟨"active", 4, []⟩ .leaf))) "30" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 3, []⟩ .leaf) "5" ⟨"active", 6, []⟩ (.node .leaf "6" ⟨"active", 6, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "4", 0⟩, ⟨"§ 4, stk. 2", "5", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 4", "5", 1⟩, ⟨"§ 5, stk. 4", "5", 2⟩, ⟨"§ 5, stk. 4", "5", 3⟩, ⟨"§ 6, stk. 1", "6", 6⟩, ⟨"§ 6, stk. 3", "5", 0⟩, ⟨"§ 6, stk. 6", "6", 1⟩, ⟨"§ 8", "6", 0⟩, ⟨"§ 10, stk. 4", "6", 0⟩, ⟨"§ 11, stk. 2", "6", 0⟩, ⟨"§ 11, stk. 4", "11", 1⟩, ⟨"§ 11, stk. 4", "11", 2⟩, ⟨"§ 11, stk. 4", "11", 3⟩, ⟨"§ 13, stk. 2", "10", 4⟩, ⟨"§ 13, stk. 2", "11", 2⟩, ⟨"§ 13, stk. 2", "11", 3⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 13, stk. 3", "10", 4⟩, ⟨"§ 13, stk. 3", "11", 2⟩, ⟨"§ 13, stk. 3", "11", 3⟩, ⟨"§ 13, stk. 3", "13", 1⟩, ⟨"§ 20, stk. 1", "6", 0⟩, ⟨"§ 22", "20", 2⟩, ⟨"§ 24, stk. 1", "23", 1⟩, ⟨"§ 24, stk. 2", "23", 1⟩, ⟨"§ 24, stk. 3", "23", 5⟩, ⟨"§ 24, stk. 3", "24", 1⟩, ⟨"§ 24, stk. 3", "24", 2⟩, ⟨"§ 24, stk. 4", "23", 3⟩, ⟨"§ 25, stk. 1", "23", 0⟩, ⟨"§ 25, stk. 1", "24", 0⟩, ⟨"§ 26, stk. 2", "26", 1⟩, ⟨"§ 26, stk. 3", "26", 1⟩, ⟨"§ 29, stk. 2", "29", 3⟩, ⟨"§ 29, stk. 2", "29", 4⟩, ⟨"§ 29, stk. 6", "29", 1⟩, ⟨"§ 29, stk. 6", "29", 2⟩, ⟨"§ 29, stk. 6", "29", 3⟩, ⟨"§ 29, stk. 6", "29", 4⟩, ⟨"§ 29, stk. 6", "29", 5⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250076805
