import DkLaw.Basic

namespace DkLaw.D.B19750041305
open DkLaw

def law : Law :=
  ⟨"B19750041305", "/eli/lta/1975/413", "BEKH",
   "Bekendtgørelse om forbud mod fiskeri med slæbende redskaber på Århus Bugt.", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19750041305
