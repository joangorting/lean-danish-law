import DkLaw.Basic

namespace DkLaw.D.A19960028630
open DkLaw

def law : Law :=
  ⟨"A19960028630", "/eli/lta/1996/286", "LOVH",
   "Lov om brug af helbredsoplysninger m.v. på arbejdsmarkedet (Helbredslov)", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 6, []⟩ .leaf) "4" ⟨"active", 4, []⟩ (.node .leaf "5" ⟨"active", 4, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "3", 0⟩, ⟨"§ 2, stk. 1", "6", 0⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 2⟩, ⟨"§ 2, stk. 4", "3", 0⟩, ⟨"§ 3, stk. 1", "2", 1⟩, ⟨"§ 3, stk. 1", "2", 4⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 5", "3", 2⟩, ⟨"§ 4, stk. 1", "8", 0⟩, ⟨"§ 4, stk. 4", "3", 4⟩, ⟨"§ 5, stk. 3", "8", 0⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 5, stk. 4", "3", 4⟩, ⟨"§ 5, stk. 4", "4", 2⟩, ⟨"§ 5, stk. 4", "4", 3⟩, ⟨"§ 7", "4", 0⟩, ⟨"§ 7", "5", 0⟩, ⟨"§ 8, stk. 1", "4", 1⟩, ⟨"§ 8, stk. 1", "5", 2⟩, ⟨"§ 8, stk. 1", "5", 3⟩, ⟨"§ 9, stk. 1", "2", 1⟩, ⟨"§ 9, stk. 1", "2", 4⟩, ⟨"§ 9, stk. 1", "3", 0⟩, ⟨"§ 9, stk. 1", "7", 0⟩, ⟨"§ 9, stk. 1", "11", 0⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 9, stk. 4", "10", 4⟩, ⟨"§ 10, stk. 1", "2", 0⟩, ⟨"§ 10, stk. 1", "4", 0⟩, ⟨"§ 10, stk. 1", "5", 0⟩, ⟨"§ 10, stk. 4", "9", 4⟩, ⟨"§ 10, stk. 4", "10", 1⟩, ⟨"§ 11, stk. 2", "4", 1⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 12", "2", 0⟩, ⟨"§ 12", "9", 0⟩, ⟨"§ 13", "2", 0⟩, ⟨"§ 13", "3", 3⟩, ⟨"§ 13", "9", 0⟩, ⟨"§ 13", "11", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19960028630
