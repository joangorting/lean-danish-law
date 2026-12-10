import DkLaw.Basic

namespace DkLaw.D.B20230008505
open DkLaw

def law : Law :=
  ⟨"B20230008505", "/eli/lta/2023/85", "BEKH",
   "Bekendtgørelse om tilskud til arealer med stivelseskartofler for 2023", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 4, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 6, stk. 1", "2", 0⟩, ⟨"§ 6, stk. 1", "4", 0⟩, ⟨"§ 7, stk. 1", "2", 1⟩, ⟨"§ 7, stk. 1", "3", 0⟩, ⟨"§ 7, stk. 2", "2", 2⟩, ⟨"§ 7, stk. 2", "4", 0⟩, ⟨"§ 10, stk. 1", "11", 1⟩, ⟨"§ 10, stk. 2", "11", 2⟩, ⟨"§ 11, stk. 2", "11", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230008505
