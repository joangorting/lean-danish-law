import DkLaw.Basic

namespace DkLaw.D.B20260103105
open DkLaw

def law : Law :=
  ⟨"B20260103105", "/eli/lta/2026/1031", "BEKH",
   "Bekendtgørelse om indberetning til og offentliggørelse af årsrapporter m.v. i Erhvervsstyrelsen for virksomheder omfattet af regnskabsregler fastsat ved eller i henhold til lovgivningen for finansiell", "Indberetningsbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 7, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 4, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 2, []⟩ .leaf))) "18" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 8, []⟩ (.node .leaf "4" ⟨"active", 4, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 2, stk. 4", "2", 1⟩, ⟨"§ 2, stk. 4", "2", 2⟩, ⟨"§ 2, stk. 4", "2", 3⟩, ⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 3, stk. 4", "2", 1⟩, ⟨"§ 3, stk. 4", "3", 7⟩, ⟨"§ 3, stk. 4", "3", 8⟩, ⟨"§ 3, stk. 5", "2", 1⟩, ⟨"§ 3, stk. 7", "3", 2⟩, ⟨"§ 3, stk. 7", "3", 3⟩, ⟨"§ 3, stk. 7", "3", 4⟩, ⟨"§ 3, stk. 7", "3", 5⟩, ⟨"§ 3, stk. 7", "3", 6⟩, ⟨"§ 4, stk. 2", "3", 0⟩, ⟨"§ 5, stk. 1", "5", 2⟩, ⟨"§ 7, stk. 1", "7", 2⟩, ⟨"§ 7, stk. 1", "7", 3⟩, ⟨"§ 7, stk. 1", "7", 4⟩, ⟨"§ 8, stk. 4", "6", 2⟩, ⟨"§ 10, stk. 1", "3", 2⟩, ⟨"§ 10, stk. 2", "3", 2⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 10, stk. 3", "6", 0⟩, ⟨"§ 10, stk. 3", "7", 0⟩, ⟨"§ 11, stk. 1", "3", 2⟩, ⟨"§ 12, stk. 1", "2", 1⟩, ⟨"§ 12, stk. 1", "2", 2⟩, ⟨"§ 13, stk. 2", "13", 2⟩, ⟨"§ 14, stk. 1", "4", 4⟩, ⟨"§ 15, stk. 4", "3", 0⟩, ⟨"§ 15, stk. 4", "4", 2⟩, ⟨"§ 17, stk. 1", "3", 1⟩, ⟨"§ 17, stk. 1", "3", 6⟩, ⟨"§ 17, stk. 1", "14", 1⟩, ⟨"§ 17, stk. 1", "14", 2⟩, ⟨"§ 18, stk. 2", "4", 4⟩, ⟨"§ 18, stk. 2", "14", 0⟩, ⟨"§ 18, stk. 3", "4", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260103105
