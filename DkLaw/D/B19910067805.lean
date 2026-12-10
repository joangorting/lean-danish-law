import DkLaw.Basic

namespace DkLaw.D.B19910067805
open DkLaw

def law : Law :=
  ⟨"B19910067805", "/eli/lta/1991/678", "BEKH",
   "Bekendtgørelse om videregivelse af oplysninger fra andre offentlige myndigheder til arbejdsløshedskasserne", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 3", "91", 7⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 3", "§ 91", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19910067805
