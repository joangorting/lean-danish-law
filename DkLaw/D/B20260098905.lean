import DkLaw.Basic

namespace DkLaw.D.B20260098905
open DkLaw

def law : Law :=
  ⟨"B20260098905", "/eli/lta/2026/989", "BEKH",
   "Bekendtgørelse om kontrakter om samarbejde om kommunale og regionale sundhedsydelser i det nære sundhedsvæsen", "",
   (.node (.node (.node .leaf "1" ⟨"active", 8, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "1", 2⟩, ⟨"§ 1, stk. 4", "1", 1⟩, ⟨"§ 1, stk. 7", "1", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260098905
