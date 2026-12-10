import DkLaw.Basic

namespace DkLaw.D.B19970051705
open DkLaw

def law : Law :=
  ⟨"B19970051705", "/eli/lta/1997/517", "BEKH",
   "Bekendtgørelse om tilladelse til opdræt af visse dyrearter", "",
   (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 2", "1", 1⟩, ⟨"§ 3", "2", 0⟩, ⟨"§ 4, stk. 1", "1", 1⟩, ⟨"§ 4, stk. 1", "1", 3⟩, ⟨"§ 4, stk. 1", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19970051705
