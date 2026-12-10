import DkLaw.Basic

namespace DkLaw.D.A20160171430
open DkLaw

def law : Law :=
  ⟨"A20160171430", "/eli/lta/2016/1714", "LOVH",
   "Lov om jobordning for veteraner", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 4, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node .leaf "8" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "2", 0⟩, ⟨"§ 1, stk. 3", "3", 0⟩, ⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 2", "1", 2⟩, ⟨"§ 2", "1", 3⟩, ⟨"§ 3, stk. 1", "1", 2⟩, ⟨"§ 3, stk. 1", "1", 3⟩, ⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 4, stk. 2", "1", 3⟩, ⟨"§ 4, stk. 3", "3", 1⟩, ⟨"§ 4, stk. 4", "1", 2⟩, ⟨"§ 4, stk. 4", "3", 0⟩, ⟨"§ 5", "3", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20160171430
