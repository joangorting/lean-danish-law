import DkLaw.Basic

namespace DkLaw.D.B20210071305
open DkLaw

def law : Law :=
  ⟨"B20210071305", "/eli/lta/2021/713", "BEKH",
   "Bekendtgørelse om konvertering af pensionstilsagn i Arbejdsmarkedets Tillægspension afgivet før 1. januar 2021", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "1 a", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1, stk. 1", "§ 1 a", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210071305
