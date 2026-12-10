import DkLaw.Basic

namespace DkLaw.D.B20190085205
open DkLaw

def law : Law :=
  ⟨"B20190085205", "/eli/lta/2019/852", "BEKH",
   "Bekendtgørelse om ferieydelse der optjenes i perioden fra 1. september 2019 til 31. august 2020", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node .leaf "5" ⟨"active", 4, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "1", 0⟩, ⟨"§ 3", "1", 0⟩, ⟨"§ 3", "2", 1⟩, ⟨"§ 4, stk. 2", "2", 2⟩, ⟨"§ 4, stk. 2", "3", 0⟩, ⟨"§ 5, stk. 4", "5", 1⟩, ⟨"§ 5, stk. 4", "5", 2⟩, ⟨"§ 5, stk. 4", "5", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190085205
