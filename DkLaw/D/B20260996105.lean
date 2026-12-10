import DkLaw.Basic

namespace DkLaw.D.B20260996105
open DkLaw

def law : Law :=
  ⟨"B20260996105", "/eli/retsinfo/2026/9961", "BEKH",
   "Folketingsbeslutning om statsrevisorernes valg og virksomhed", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "14" ⟨"repealed", 0, []⟩ .leaf) "15" ⟨"repealed", 0, []⟩ .leaf) "16" ⟨"repealed", 0, []⟩ (.node .leaf "17" ⟨"active", 2, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 8, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 9, stk. 3", "9", 2⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 12, stk. 1", "11", 0⟩, ⟨"§ 12, stk. 1", "1", 2⟩, ⟨"§ 12, stk. 2", "11", 3⟩, ⟨"§ 12, stk. 2", "11", 4⟩, ⟨"§ 12, stk. 3", "11", 0⟩, ⟨"§ 12, stk. 3", "1", 2⟩, ⟨"§ 13, stk. 2", "1", 2⟩, ⟨"§ 13, stk. 3", "12", 2⟩, ⟨"§ 13, stk. 3", "12", 3⟩, ⟨"§ 13, stk. 4", "11", 3⟩, ⟨"§ 2, stk. 2", "12", 0⟩, ⟨"§ 2, stk. 2", "14", 0⟩, ⟨"§ 2, stk. 2", "16", 0⟩, ⟨"§ 2, stk. 2", "1", 0⟩, ⟨"§ 2, stk. 3", "13", 0⟩, ⟨"§ 2, stk. 3", "16", 1⟩, ⟨"§ 2, stk. 3", "1", 0⟩, ⟨"§ 2, stk. 3", "11", 3⟩, ⟨"§ 2, stk. 4", "2", 3⟩, ⟨"§ 2, stk. 5", "2", 4⟩, ⟨"§ 2, stk. 6", "2", 2⟩, ⟨"§ 2, stk. 6", "2", 3⟩, ⟨"§ 2, stk. 8", "2", 3⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2, stk. 2", "§ 14", "repealed_para"⟩, ⟨"§ 2, stk. 2", "§ 16", "repealed_para"⟩, ⟨"§ 2, stk. 3", "§ 16", "repealed_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260996105
