import DkLaw.Basic

namespace DkLaw.D.B20210262905
open DkLaw

def law : Law :=
  ⟨"B20210262905", "/eli/lta/2021/2629", "BEKH",
   "Bekendtgørelse om undtagelse af PSO-udgifter fra delloftet for driftsudgifter i 2021", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "29", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 29", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210262905
