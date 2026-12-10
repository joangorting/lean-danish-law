import DkLaw.Basic

namespace DkLaw.D.B20210172305
open DkLaw

def law : Law :=
  ⟨"B20210172305", "/eli/lta/2021/1723", "BEKH",
   "Bekendtgørelse om undtagelse af kompensation til Post Danmark A/S fra delloftet for driftsudgifter", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "28", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 28", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210172305
