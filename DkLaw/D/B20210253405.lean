import DkLaw.Basic

namespace DkLaw.D.B20210253405
open DkLaw

def law : Law :=
  ⟨"B20210253405", "/eli/lta/2021/2534", "BEKH",
   "Bekendtgørelse om ændring i forretningernes fordeling mellem ministrene", "",
   (.node .leaf "1" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "1", 4⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 1, stk. 4", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210253405
