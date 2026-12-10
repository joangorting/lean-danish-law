import DkLaw.Basic

namespace DkLaw.D.B19950055805
open DkLaw

def law : Law :=
  ⟨"B19950055805", "/eli/lta/1995/558", "BEKH",
   "Bekendtgørelse om forhåndsgodkendelse af internationale forskningsprojekter (125 pct-ordningen)", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19950055805
