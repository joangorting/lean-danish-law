import DkLaw.Basic

namespace DkLaw.D.B20180150705
open DkLaw

def law : Law :=
  ⟨"B20180150705", "/eli/lta/2018/1507", "BEKH",
   "Bekendtgørelse om regnskab for folkehøjskoler", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 4, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 8, []⟩ (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 5, []⟩ (.node .leaf "8" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "3", 1⟩, ⟨"§ 3, stk. 3", "5", 1⟩, ⟨"§ 3, stk. 3", "5", 2⟩, ⟨"§ 3, stk. 3", "5", 3⟩, ⟨"§ 5, stk. 3", "6", 0⟩, ⟨"§ 5, stk. 8", "5", 7⟩, ⟨"§ 5, stk. 8", "5", 4⟩, ⟨"§ 7, stk. 2", "6", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20180150705
