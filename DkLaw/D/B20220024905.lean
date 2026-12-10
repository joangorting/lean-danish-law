import DkLaw.Basic

namespace DkLaw.D.B20220024905
open DkLaw

def law : Law :=
  ⟨"B20220024905", "/eli/lta/2022/249", "BEKH",
   "Bekendtgørelse om udførelse af opgaver i henhold til Europa-Parlamentets og Rådets forordning (EF) nr. 1005/2009 af 16. september 2009 om stoffer, der nedbryder ozonlaget", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220024905
