import DkLaw.Basic

namespace DkLaw.D.A20130137429
open DkLaw

def law : Law :=
  ⟨"A20130137429", "/eli/lta/2013/1374", "LBKH",
   "Bekendtgørelse af lov om Erhvervsankenævnet", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "4 a" ⟨"active", 3, []⟩ .leaf)) "4 b" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4 c" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 1", "1", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20130137429
