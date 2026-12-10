import DkLaw.Basic

namespace DkLaw.D.A20050143230
open DkLaw

def law : Law :=
  ⟨"A20050143230", "/eli/lta/2005/1432", "LOVH",
   "Lov om overtagelse af brugsretten til danske skibe", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 5, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 6, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 4, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 2, stk. 1", "4", 2⟩, ⟨"§ 2, stk. 3", "1", 0⟩, ⟨"§ 2, stk. 3", "1", 1⟩, ⟨"§ 2, stk. 4", "1", 1⟩, ⟨"§ 3", "1", 0⟩, ⟨"§ 4, stk. 3", "1", 0⟩, ⟨"§ 8, stk. 1", "1", 1⟩, ⟨"§ 8, stk. 1", "4", 2⟩, ⟨"§ 8, stk. 1", "5", 0⟩, ⟨"§ 8, stk. 3", "8", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20050143230
