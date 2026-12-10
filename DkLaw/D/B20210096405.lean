import DkLaw.Basic

namespace DkLaw.D.B20210096405
open DkLaw

def law : Law :=
  ⟨"B20210096405", "/eli/lta/2021/964", "BEKH",
   "Bekendtgørelse om indstilling af forskningsaktive medlemmer til de videnskabsetiske medicinske komitéer", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210096405
