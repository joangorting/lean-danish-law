import DkLaw.Basic

namespace DkLaw.D.B20240121505
open DkLaw

def law : Law :=
  ⟨"B20240121505", "/eli/lta/2024/1215", "BEKH",
   "Bekendtgørelse om fjernaflæste elmålere og måling af elektricitet i slutforbruget", "Målerbekendtgørelsen",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 5, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 4, []⟩ (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 4, []⟩ (.node (.node .leaf "8" ⟨"active", 5, []⟩ .leaf) "9" ⟨"active", 6, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "4", 0⟩, ⟨"§ 2, stk. 2", "7", 0⟩, ⟨"§ 2, stk. 2", "12", 0⟩, ⟨"§ 2, stk. 3", "4", 0⟩, ⟨"§ 2, stk. 3", "7", 0⟩, ⟨"§ 7, stk. 1", "5", 0⟩, ⟨"§ 8, stk. 4", "8", 2⟩, ⟨"§ 9, stk. 3", "9", 2⟩, ⟨"§ 10, stk. 1", "12", 2⟩, ⟨"§ 10, stk. 1", "12", 3⟩, ⟨"§ 10, stk. 2", "8", 1⟩, ⟨"§ 10, stk. 2", "8", 2⟩, ⟨"§ 10, stk. 2", "9", 1⟩, ⟨"§ 10, stk. 3", "4", 0⟩, ⟨"§ 10, stk. 3", "7", 0⟩, ⟨"§ 10, stk. 3", "2", 1⟩, ⟨"§ 10, stk. 4", "10", 2⟩, ⟨"§ 10, stk. 4", "10", 1⟩, ⟨"§ 10, stk. 5", "10", 1⟩, ⟨"§ 10, stk. 5", "10", 2⟩, ⟨"§ 10, stk. 5", "10", 3⟩, ⟨"§ 12, stk. 1", "4", 0⟩, ⟨"§ 12, stk. 1", "7", 0⟩, ⟨"§ 12, stk. 1", "8", 1⟩, ⟨"§ 12, stk. 2", "4", 3⟩, ⟨"§ 12, stk. 3", "4", 1⟩, ⟨"§ 12, stk. 4", "2", 2⟩, ⟨"§ 12, stk. 4", "12", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240121505
