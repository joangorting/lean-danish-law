import DkLaw.Basic

namespace DkLaw.D.A19850022230
open DkLaw

def law : Law :=
  ⟨"A19850022230", "/eli/lta/1985/222", "LOVH",
   "Lov om et særligt grønlandsk flag", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1, stk. 2", "§ 2", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19850022230
