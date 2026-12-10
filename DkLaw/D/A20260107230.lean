import DkLaw.Basic

namespace DkLaw.D.A20260107230
open DkLaw

def law : Law :=
  ⟨"A20260107230", "/eli/lta/2026/1072", "LOVH",
   "Lov om systematisk gennemgang af udvalgte sager om førtidspension m.v.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node (.node .leaf "12" ⟨"active", 5, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf))) "19" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 4, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 6, []⟩ .leaf) "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 5, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "3", 0⟩, ⟨"§ 2, stk. 1", "3", 0⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 4, stk. 2", "8", 0⟩, ⟨"§ 5, stk. 1", "2", 1⟩, ⟨"§ 5, stk. 1", "3", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 5, stk. 4", "6", 2⟩, ⟨"§ 6, stk. 1", "2", 0⟩, ⟨"§ 6, stk. 1", "3", 0⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 6, stk. 5", "3", 0⟩, ⟨"§ 6, stk. 6", "3", 0⟩, ⟨"§ 7, stk. 1", "6", 2⟩, ⟨"§ 7, stk. 1", "8", 0⟩, ⟨"§ 7, stk. 1", "6", 3⟩, ⟨"§ 7, stk. 4", "9", 1⟩, ⟨"§ 7, stk. 4", "9", 5⟩, ⟨"§ 7, stk. 4", "7", 1⟩, ⟨"§ 9, stk. 1", "10", 0⟩, ⟨"§ 9, stk. 1", "11", 0⟩, ⟨"§ 9, stk. 1", "6", 3⟩, ⟨"§ 9, stk. 5", "7", 4⟩, ⟨"§ 10", "3", 0⟩, ⟨"§ 10", "9", 0⟩, ⟨"§ 11, stk. 1", "10", 0⟩, ⟨"§ 11, stk. 1", "6", 2⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 11, stk. 4", "10", 0⟩, ⟨"§ 11, stk. 4", "9", 1⟩, ⟨"§ 12, stk. 1", "2", 2⟩, ⟨"§ 12, stk. 1", "2", 3⟩, ⟨"§ 12, stk. 1", "2", 4⟩, ⟨"§ 12, stk. 1", "6", 2⟩, ⟨"§ 12, stk. 2", "7", 1⟩, ⟨"§ 12, stk. 2", "6", 4⟩, ⟨"§ 12, stk. 3", "9", 1⟩, ⟨"§ 12, stk. 3", "9", 5⟩, ⟨"§ 12, stk. 4", "9", 1⟩, ⟨"§ 12, stk. 5", "11", 0⟩, ⟨"§ 14, stk. 1", "6", 0⟩, ⟨"§ 15", "9", 0⟩, ⟨"§ 15", "11", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20260107230
