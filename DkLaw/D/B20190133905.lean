import DkLaw.Basic

namespace DkLaw.D.B20190133905
open DkLaw

def law : Law :=
  ⟨"B20190133905", "/eli/lta/2019/1339", "BEKH",
   "Bekendtgørelse om godtgørelse af visse punktafgifter til godkendte humanitære organisationer m.v.", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 1⟩, ⟨"§ 2", "1", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190133905
