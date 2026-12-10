import DkLaw.Basic

namespace DkLaw.D.B20250052605
open DkLaw

def law : Law :=
  ⟨"B20250052605", "/eli/lta/2025/526", "BEKH",
   "Bekendtgørelse om fordeling af kreds- og tillægsmandater ved folketingsvalg", "",
   (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "1", 2⟩, ⟨"§ 1, stk. 1", "1", 3⟩, ⟨"§ 1, stk. 1", "1", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250052605
