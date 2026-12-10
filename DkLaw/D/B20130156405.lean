import DkLaw.Basic

namespace DkLaw.D.B20130156405
open DkLaw

def law : Law :=
  ⟨"B20130156405", "/eli/lta/2013/1564", "BEKH",
   "Bekendtgørelse om afgørelse i sager om aktindsigt, sammenstilling af oplysninger og indsigt i databeskrivelser m.v. på Skatteministeriets område", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 4, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 4", "2", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20130156405
