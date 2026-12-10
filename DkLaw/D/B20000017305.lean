import DkLaw.Basic

namespace DkLaw.D.B20000017305
open DkLaw

def law : Law :=
  ⟨"B20000017305", "/eli/lta/2000/173", "BEKH",
   "Bekendtgørelse om rejse- og befordringsgodtgørelse", "",
   (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "2" ⟨"active", 5, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 5⟩, ⟨"§ 2, stk. 3", "2", 5⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20000017305
