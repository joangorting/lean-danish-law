import DkLaw.Basic

namespace DkLaw.D.A19760059730
open DkLaw

def law : Law :=
  ⟨"A19760059730", "/eli/lta/1976/597", "LOVH",
   "Lov om Danmarks Riges fiskeriterritorium", "",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "1", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19760059730
