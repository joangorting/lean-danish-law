import DkLaw.Basic

namespace DkLaw.D.B20110077205
open DkLaw

def law : Law :=
  ⟨"B20110077205", "/eli/lta/2011/772", "BEKH",
   "Bekendtgørelse om indberetning og mindstegrænse for renoveringer under Byggeskadefonden", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 4, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "2", 0⟩, ⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 3, stk. 2", "1", 0⟩, ⟨"§ 4, stk. 4", "3", 2⟩, ⟨"§ 4, stk. 4", "4", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20110077205
