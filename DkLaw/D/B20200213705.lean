import DkLaw.Basic

namespace DkLaw.D.B20200213705
open DkLaw

def law : Law :=
  ⟨"B20200213705", "/eli/lta/2020/2137", "BEKH",
   "Bekendtgørelse om eftersyn af byggerier og renoveringer under Byggeskadefonden", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 7, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "1", 0⟩, ⟨"§ 3, stk. 2", "8", 0⟩, ⟨"§ 4, stk. 1", "1", 0⟩, ⟨"§ 5, stk. 6", "5", 1⟩, ⟨"§ 5, stk. 7", "5", 5⟩, ⟨"§ 7, stk. 1", "1", 0⟩, ⟨"§ 7, stk. 3", "1", 0⟩, ⟨"§ 8, stk. 1", "3", 1⟩, ⟨"§ 8, stk. 1", "4", 1⟩, ⟨"§ 10", "3", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200213705
