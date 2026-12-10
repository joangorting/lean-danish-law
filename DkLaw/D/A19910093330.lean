import DkLaw.Basic

namespace DkLaw.D.A19910093330
open DkLaw

def law : Law :=
  ⟨"A19910093330", "/eli/lta/1991/933", "LOVH",
   "Lov om ophævelse af lov om statens bygge- og boligfond", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 4, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 4", "1", 2⟩, ⟨"§ 2, stk. 4", "1", 3⟩, ⟨"§ 2, stk. 4", "10", 0⟩, ⟨"§ 2, stk. 4", "13", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2, stk. 4", "§ 1, stk. 2", "stk_out_of_range"⟩, ⟨"§ 2, stk. 4", "§ 1, stk. 3", "stk_out_of_range"⟩, ⟨"§ 2, stk. 4", "§ 10", "missing_para"⟩, ⟨"§ 2, stk. 4", "§ 13", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19910093330
