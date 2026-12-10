import DkLaw.Basic

namespace DkLaw.D.B20210070105
open DkLaw

def law : Law :=
  ⟨"B20210070105", "/eli/lta/2021/701", "BEKH",
   "Bekendtgørelse om undtagelse af udgifter til erstatning for aflivede mink som følge af COVID-19 fra delloft for driftsudgifter", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "24", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 24", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210070105
