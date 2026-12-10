import DkLaw.Basic

namespace DkLaw.D.B20140062705
open DkLaw

def law : Law :=
  ⟨"B20140062705", "/eli/lta/2014/627", "BEKH",
   "Bekendtgørelse om inseminering af får og/eller geder", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node .leaf "8" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "1", 2⟩, ⟨"§ 2, stk. 1", "1", 2⟩, ⟨"§ 7, stk. 1", "1", 1⟩, ⟨"§ 7, stk. 1", "1", 3⟩, ⟨"§ 7, stk. 1", "2", 2⟩, ⟨"§ 7, stk. 1", "3", 0⟩, ⟨"§ 7, stk. 1", "5", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20140062705
