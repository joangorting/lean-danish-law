import DkLaw.Basic

namespace DkLaw.D.A20060049730
open DkLaw

def law : Law :=
  ⟨"A20060049730", "/eli/lta/2006/497", "LOVH",
   "Lov om konkurrencemæssig ligestilling mellem kommuners og regioners egenproduktion og køb af ydelser hos eksterne leverandører i relation til udgifter til merværdiafgift m.v. samt om Momsfondet", "",
   (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 5, []⟩ (.node .leaf "7" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 2, stk. 2", "1", 0⟩, ⟨"§ 2, stk. 2", "6", 3⟩, ⟨"§ 2, stk. 2", "6", 4⟩, ⟨"§ 2, stk. 3", "1", 0⟩, ⟨"§ 2, stk. 3", "2", 2⟩, ⟨"§ 3", "2", 0⟩, ⟨"§ 4", "1", 0⟩, ⟨"§ 6, stk. 2", "1", 0⟩, ⟨"§ 6, stk. 2", "2", 0⟩, ⟨"§ 6, stk. 2", "5", 0⟩, ⟨"§ 6, stk. 3", "1", 0⟩, ⟨"§ 6, stk. 4", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20060049730
