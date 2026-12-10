import DkLaw.Basic

namespace DkLaw.D.A20030032630
open DkLaw

def law : Law :=
  ⟨"A20030032630", "/eli/lta/2003/326", "LOVH",
   "Lov om markedsføring af sundhedsydelser", "",
   (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "2" ⟨"active", 5, []⟩ (.node .leaf "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 7, []⟩ (.node (.node .leaf "5" ⟨"active", 5, []⟩ .leaf) "6" ⟨"active", 2, []⟩ (.node .leaf "7" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 4", "1", 1⟩, ⟨"§ 1, stk. 4", "1", 2⟩, ⟨"§ 1, stk. 4", "1", 3⟩, ⟨"§ 1, stk. 5", "1", 1⟩, ⟨"§ 1, stk. 5", "1", 2⟩, ⟨"§ 1, stk. 5", "1", 3⟩, ⟨"§ 1, stk. 5", "1", 4⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 6", "5", 1⟩, ⟨"§ 4, stk. 6", "5", 2⟩, ⟨"§ 5, stk. 1", "2", 1⟩, ⟨"§ 5, stk. 1", "2", 2⟩, ⟨"§ 5, stk. 1", "2", 3⟩, ⟨"§ 5, stk. 1", "2", 5⟩, ⟨"§ 5, stk. 1", "3", 2⟩, ⟨"§ 5, stk. 1", "3", 3⟩, ⟨"§ 5, stk. 2", "2", 2⟩, ⟨"§ 5, stk. 2", "2", 3⟩, ⟨"§ 5, stk. 3", "4", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20030032630
