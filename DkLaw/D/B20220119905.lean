import DkLaw.Basic

namespace DkLaw.D.B20220119905
open DkLaw

def law : Law :=
  ⟨"B20220119905", "/eli/lta/2022/1199", "BEKH",
   "Bekendtgørelse om offentliggørelse af prisindeks for ejendomssalg efter ejendomsvurderingsloven", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 3, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "2", 0⟩, ⟨"§ 3, stk. 3", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220119905
