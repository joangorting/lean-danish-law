import DkLaw.Basic

namespace DkLaw.D.B19990015205
open DkLaw

def law : Law :=
  ⟨"B19990015205", "/eli/lta/1999/152", "BEKH",
   "Bekendtgørelse om anvendelse af EF-domskonventionen m.v.", "",
   (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19990015205
