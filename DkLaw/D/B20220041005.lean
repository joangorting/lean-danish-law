import DkLaw.Basic

namespace DkLaw.D.B20220041005
open DkLaw

def law : Law :=
  ⟨"B20220041005", "/eli/lta/2022/410", "BEKH",
   "Bekendtgørelse om adgang til ydelser efter sundhedsloven for udenlandske statsborgere, der er beskæftiget her i landet af en udenlandsk stat eller en international organisation", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220041005
