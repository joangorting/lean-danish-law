import DkLaw.Basic

namespace DkLaw.D.B20140080005
open DkLaw

def law : Law :=
  ⟨"B20140080005", "/eli/lta/2014/800", "BEKH",
   "Bekendtgørelse om personer indlagt på psykiatrisk afdeling i Grønland i henhold til kriminalretlig afgørelse", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20140080005
