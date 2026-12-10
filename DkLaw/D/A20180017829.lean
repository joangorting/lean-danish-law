import DkLaw.Basic

namespace DkLaw.D.A20180017829
open DkLaw

def law : Law :=
  ⟨"A20180017829", "/eli/lta/2018/178", "LBKH",
   "Bekendtgørelse af lov om hæftelse for børns erstatningsansvar og om skærpet erstatningsansvar for anstiftere og ledere af opløb", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "1 a" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20180017829
