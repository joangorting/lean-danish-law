import DkLaw.Basic

namespace DkLaw.D.B20260003705
open DkLaw

def law : Law :=
  ⟨"B20260003705", "/eli/lta/2026/37", "BEKH",
   "Bekendtgørelse om beregning af samfundsøkonomisk hensigtsmæssighed ved forsyning af områder med grundvandssænkende foranstaltninger", "Beregningsbekendtgørelsen",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 8, []⟩ .leaf) "6" ⟨"active", 5, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 4, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "3", 0⟩, ⟨"§ 2", "4", 0⟩, ⟨"§ 2", "5", 0⟩, ⟨"§ 2", "6", 0⟩, ⟨"§ 2", "8", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "10", 0⟩, ⟨"§ 4, stk. 5", "10", 0⟩, ⟨"§ 5, stk. 8", "10", 0⟩, ⟨"§ 6, stk. 1", "4", 0⟩, ⟨"§ 6, stk. 1", "5", 0⟩, ⟨"§ 6, stk. 5", "10", 0⟩, ⟨"§ 6, stk. 5", "6", 2⟩, ⟨"§ 6, stk. 5", "6", 3⟩, ⟨"§ 6, stk. 5", "6", 4⟩, ⟨"§ 7", "6", 0⟩, ⟨"§ 8, stk. 1", "6", 0⟩, ⟨"§ 8, stk. 2", "6", 1⟩, ⟨"§ 8, stk. 4", "10", 0⟩, ⟨"§ 9, stk. 1", "8", 1⟩, ⟨"§ 9, stk. 2", "8", 1⟩, ⟨"§ 9, stk. 3", "10", 0⟩, ⟨"§ 10, stk. 1", "3", 3⟩, ⟨"§ 10, stk. 1", "4", 5⟩, ⟨"§ 10, stk. 1", "5", 8⟩, ⟨"§ 10, stk. 1", "6", 5⟩, ⟨"§ 10, stk. 1", "8", 4⟩, ⟨"§ 10, stk. 1", "9", 3⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 10, stk. 3", "10", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260003705
