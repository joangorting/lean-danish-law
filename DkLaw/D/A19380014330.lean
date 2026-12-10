import DkLaw.Basic

namespace DkLaw.D.A19380014330
open DkLaw

def law : Law :=
  ⟨"A19380014330", "/eli/lta/1938/143", "LOVH",
   "Lov om private Vejrettigheder. (* 1)", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 4, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 5", "1", 0⟩, ⟨"§ 5", "22", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 5", "§ 22", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19380014330
