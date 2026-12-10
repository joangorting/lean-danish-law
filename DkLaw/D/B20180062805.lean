import DkLaw.Basic

namespace DkLaw.D.B20180062805
open DkLaw

def law : Law :=
  ⟨"B20180062805", "/eli/lta/2018/628", "BEKH",
   "Bekendtgørelse for Grønland om anvendelse af reglerne for statslige aktieselskaber", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "1", 2⟩, ⟨"§ 2", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20180062805
