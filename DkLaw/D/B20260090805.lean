import DkLaw.Basic

namespace DkLaw.D.B20260090805
open DkLaw

def law : Law :=
  ⟨"B20260090805", "/eli/lta/2026/908", "BEKH",
   "Bekendtgørelse om certifikater til bekræftelse af forsikring eller anden garanti til dækning af erstatningsansvar ved ulykker under søtransport af passagerer", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 6, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "17" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 7, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 1, stk. 4", "1", 1⟩, ⟨"§ 1, stk. 5", "1", 3⟩, ⟨"§ 1, stk. 5", "1", 4⟩, ⟨"§ 1, stk. 6", "1", 1⟩, ⟨"§ 2, stk. 1", "1", 1⟩, ⟨"§ 2, stk. 1", "1", 2⟩, ⟨"§ 2, stk. 1", "1", 6⟩, ⟨"§ 2, stk. 1", "4", 0⟩, ⟨"§ 2, stk. 2", "1", 3⟩, ⟨"§ 2, stk. 2", "1", 4⟩, ⟨"§ 3, stk. 1", "2", 1⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 3, stk. 7", "3", 2⟩, ⟨"§ 5", "1", 2⟩, ⟨"§ 5", "4", 0⟩, ⟨"§ 5", "10", 0⟩, ⟨"§ 6", "4", 0⟩, ⟨"§ 6", "3", 2⟩, ⟨"§ 6", "3", 3⟩, ⟨"§ 6", "3", 4⟩, ⟨"§ 6", "3", 5⟩, ⟨"§ 6", "3", 6⟩, ⟨"§ 7, stk. 1", "3", 2⟩, ⟨"§ 7, stk. 1", "3", 3⟩, ⟨"§ 7, stk. 1", "3", 4⟩, ⟨"§ 7, stk. 1", "3", 5⟩, ⟨"§ 7, stk. 1", "3", 6⟩, ⟨"§ 8, stk. 1", "3", 2⟩, ⟨"§ 8, stk. 1", "3", 3⟩, ⟨"§ 8, stk. 1", "3", 4⟩, ⟨"§ 8, stk. 1", "3", 5⟩, ⟨"§ 8, stk. 1", "3", 6⟩, ⟨"§ 11, stk. 1", "10", 0⟩, ⟨"§ 11, stk. 2", "5", 0⟩, ⟨"§ 15, stk. 1", "2", 1⟩, ⟨"§ 15, stk. 1", "2", 2⟩, ⟨"§ 15, stk. 1", "12", 2⟩, ⟨"§ 15, stk. 1", "12", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260090805
