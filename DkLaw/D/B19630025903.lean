import DkLaw.Basic

namespace DkLaw.D.B19630025903
open DkLaw

def law : Law :=
  ⟨"B19630025903", "/eli/lta/1963/259", "ANDH",
   "Anordning vedrørende udøvelsen af dansk højhedsret over den kontinentale sokkel.", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "2", 0⟩, ⟨"§ 3", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19630025903
