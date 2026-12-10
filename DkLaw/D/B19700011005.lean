import DkLaw.Basic

namespace DkLaw.D.B19700011005
open DkLaw

def law : Law :=
  ⟨"B19700011005", "/eli/lta/1970/110", "BEKH",
   "Bekendtgørelse om gennemførelse af den statslige amtsinddeling", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 4, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19700011005
