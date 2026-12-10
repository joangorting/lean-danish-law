import DkLaw.Basic

namespace DkLaw.D.B20220052305
open DkLaw

def law : Law :=
  ⟨"B20220052305", "/eli/lta/2022/523", "BEKH",
   "Bekendtgørelse om oplysningskrav m.v. ved udbud af elektroniske kommunikationsnet og -tjenester", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 5, []⟩ (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node .leaf "8" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "4", 0⟩, ⟨"§ 1, stk. 3", "5", 0⟩, ⟨"§ 1, stk. 3", "6", 1⟩, ⟨"§ 1, stk. 3", "6", 2⟩, ⟨"§ 1, stk. 3", "7", 0⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 4, stk. 1", "7", 0⟩, ⟨"§ 7", "4", 0⟩, ⟨"§ 7", "5", 0⟩, ⟨"§ 7", "6", 1⟩, ⟨"§ 7", "6", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220052305
