import DkLaw.Basic

namespace DkLaw.D.B20250167605
open DkLaw

def law : Law :=
  ⟨"B20250167605", "/eli/lta/2025/1676", "BEKH",
   "Bekendtgørelse om ændring i forretningernes fordeling mellem ministrene", "",
   (.node .leaf "1" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "15 a", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 15 a", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250167605
