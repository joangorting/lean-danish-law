import DkLaw.Basic

namespace DkLaw.D.B20090108305
open DkLaw

def law : Law :=
  ⟨"B20090108305", "/eli/lta/2009/1083", "BEKH",
   "Bekendtgørelse om søvejsregler", "",
   (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node .leaf "5" ⟨"active", 4, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 1", "2", 0⟩, ⟨"§ 5, stk. 2", "4", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20090108305
