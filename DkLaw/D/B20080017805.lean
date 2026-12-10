import DkLaw.Basic

namespace DkLaw.D.B20080017805
open DkLaw

def law : Law :=
  ⟨"B20080017805", "/eli/lta/2008/178", "BEKH",
   "Bekendtgørelse om forsvarets varetagelse af politimæssige opgaver til søs", "",
   (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ (.node .leaf "7" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 3, stk. 1", "6", 0⟩, ⟨"§ 4", "1", 2⟩, ⟨"§ 4", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20080017805
