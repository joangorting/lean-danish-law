import DkLaw.Basic

namespace DkLaw.D.B20250171505
open DkLaw

def law : Law :=
  ⟨"B20250171505", "/eli/lta/2025/1715", "BEKH",
   "Bekendtgørelse om støtte til små slagterier", "",
   (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 5, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "24", 0⟩, ⟨"§ 2, stk. 2", "2", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1, stk. 3", "§ 24", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250171505
