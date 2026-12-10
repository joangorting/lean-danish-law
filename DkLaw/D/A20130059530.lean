import DkLaw.Basic

namespace DkLaw.D.A20130059530
open DkLaw

def law : Law :=
  ⟨"A20130059530", "/eli/lta/2013/595", "LOVH",
   "Lov om vikarers retsstilling ved udsendelse af et vikarbureau m.v.", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 5, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 5, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 8, stk. 1", "4", 2⟩, ⟨"§ 8, stk. 1", "7", 1⟩, ⟨"§ 8, stk. 2", "3", 1⟩, ⟨"§ 8, stk. 2", "3", 2⟩, ⟨"§ 8, stk. 2", "3", 3⟩, ⟨"§ 8, stk. 2", "3", 4⟩, ⟨"§ 8, stk. 3", "3", 1⟩, ⟨"§ 8, stk. 3", "3", 2⟩, ⟨"§ 8, stk. 3", "3", 3⟩, ⟨"§ 8, stk. 3", "3", 4⟩, ⟨"§ 8, stk. 3", "5", 1⟩, ⟨"§ 8, stk. 3", "6", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20130059530
