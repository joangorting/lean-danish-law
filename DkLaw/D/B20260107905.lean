import DkLaw.Basic

namespace DkLaw.D.B20260107905
open DkLaw

def law : Law :=
  ⟨"B20260107905", "/eli/lta/2026/1079", "BEKH",
   "Bekendtgørelse for Grønland om tilrådighedsstillelse og anvendelse af MitID-løsningen og Nem-Log-in for offentlige myndigheder og offentligretlige organer", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 13, []⟩ (.node .leaf "12" ⟨"active", 5, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 6, []⟩ (.node .leaf "16" ⟨"active", 4, []⟩ .leaf))) "17" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 5, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 5, []⟩ .leaf)) "6" ⟨"active", 6, []⟩ (.node (.node .leaf "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 3", "4", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "5", 0⟩, ⟨"§ 3, stk. 3", "8", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 1", "12", 1⟩, ⟨"§ 5, stk. 2", "12", 1⟩, ⟨"§ 5, stk. 4", "12", 1⟩, ⟨"§ 5, stk. 5", "12", 1⟩, ⟨"§ 6, stk. 6", "6", 3⟩, ⟨"§ 9, stk. 2", "12", 1⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 10, stk. 4", "1", 2⟩, ⟨"§ 10, stk. 4", "10", 3⟩, ⟨"§ 11, stk. 1", "5", 0⟩, ⟨"§ 11, stk. 1", "2", 2⟩, ⟨"§ 11, stk. 2", "6", 0⟩, ⟨"§ 11, stk. 3", "7", 0⟩, ⟨"§ 11, stk. 4", "11", 1⟩, ⟨"§ 11, stk. 4", "11", 2⟩, ⟨"§ 11, stk. 4", "11", 3⟩, ⟨"§ 11, stk. 5", "11", 1⟩, ⟨"§ 11, stk. 5", "11", 2⟩, ⟨"§ 11, stk. 5", "11", 3⟩, ⟨"§ 11, stk. 6", "11", 1⟩, ⟨"§ 11, stk. 6", "11", 2⟩, ⟨"§ 11, stk. 6", "11", 3⟩, ⟨"§ 11, stk. 7", "11", 1⟩, ⟨"§ 11, stk. 7", "11", 2⟩, ⟨"§ 11, stk. 7", "11", 3⟩, ⟨"§ 11, stk. 8", "11", 4⟩, ⟨"§ 11, stk. 8", "11", 5⟩, ⟨"§ 11, stk. 8", "11", 6⟩, ⟨"§ 11, stk. 8", "11", 7⟩, ⟨"§ 11, stk. 9", "11", 4⟩, ⟨"§ 11, stk. 9", "11", 6⟩, ⟨"§ 11, stk. 10", "8", 0⟩, ⟨"§ 11, stk. 10", "8", 3⟩, ⟨"§ 11, stk. 13", "11", 1⟩, ⟨"§ 11, stk. 13", "11", 2⟩, ⟨"§ 11, stk. 13", "11", 3⟩, ⟨"§ 11, stk. 13", "11", 4⟩, ⟨"§ 11, stk. 13", "11", 5⟩, ⟨"§ 11, stk. 13", "11", 6⟩, ⟨"§ 11, stk. 13", "11", 7⟩, ⟨"§ 11, stk. 13", "11", 8⟩, ⟨"§ 11, stk. 13", "11", 9⟩, ⟨"§ 11, stk. 13", "11", 10⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 12, stk. 4", "12", 1⟩, ⟨"§ 12, stk. 5", "11", 0⟩, ⟨"§ 13", "12", 5⟩, ⟨"§ 15, stk. 1", "15", 2⟩, ⟨"§ 15, stk. 4", "12", 1⟩, ⟨"§ 15, stk. 5", "15", 4⟩, ⟨"§ 16, stk. 3", "16", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260107905
