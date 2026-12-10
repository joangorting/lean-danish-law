import DkLaw.Basic

namespace DkLaw.D.B20250051105
open DkLaw

def law : Law :=
  ⟨"B20250051105", "/eli/lta/2025/511", "BEKH",
   "Bekendtgørelse om vejledning af en sigtet under en administrativ straffesag, der bliver behandlet af Skatteforvaltningen", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 3, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250051105
