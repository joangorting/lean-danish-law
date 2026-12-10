import DkLaw.Basic

namespace DkLaw.D.A20040112830
open DkLaw

def law : Law :=
  ⟨"A20040112830", "/eli/lta/2004/1128", "LOVH",
   "Lov om årpenge for prinsesse Alexandra", "",
   (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 1⟩, ⟨"§ 2", "1", 5⟩, ⟨"§ 3", "1", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20040112830
