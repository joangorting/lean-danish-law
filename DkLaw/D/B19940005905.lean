import DkLaw.Basic

namespace DkLaw.D.B19940005905
open DkLaw

def law : Law :=
  ⟨"B19940005905", "/eli/lta/1994/59", "BEKH",
   "Bekendtgørelse om behandling af ansøgninger om værnepligtens opfyldelse ved bistandsarbejde i udviklingslande", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node (.node .leaf "4" ⟨"active", 3, []⟩ .leaf) "5" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 1", "2", 0⟩, ⟨"§ 4, stk. 1", "3", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19940005905
