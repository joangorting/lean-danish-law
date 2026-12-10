import DkLaw.Basic

namespace DkLaw.D.B20250142605
open DkLaw

def law : Law :=
  ⟨"B20250142605", "/eli/lta/2025/1426", "BEKH",
   "Bekendtgørelse om dækning af omkostninger i forbindelse med administration og tilsyn efter miljøskadeloven", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "3", 2⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250142605
