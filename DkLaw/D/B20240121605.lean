import DkLaw.Basic

namespace DkLaw.D.B20240121605
open DkLaw

def law : Law :=
  ⟨"B20240121605", "/eli/lta/2024/1216", "BEKH",
   "Bekendtgørelse om bekæmpelse af smitsom blæreudslæt hos grise", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 5, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 5, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4", "5", 2⟩, ⟨"§ 5, stk. 1", "3", 0⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 5, stk. 5", "5", 2⟩, ⟨"§ 6, stk. 3", "8", 0⟩, ⟨"§ 7, stk. 1", "5", 0⟩, ⟨"§ 7, stk. 2", "3", 0⟩, ⟨"§ 7, stk. 3", "7", 2⟩, ⟨"§ 7, stk. 4", "5", 0⟩, ⟨"§ 7, stk. 5", "5", 2⟩, ⟨"§ 10, stk. 1", "4", 0⟩, ⟨"§ 10, stk. 1", "6", 0⟩, ⟨"§ 10, stk. 1", "7", 2⟩, ⟨"§ 10, stk. 1", "7", 5⟩, ⟨"§ 10, stk. 1", "9", 1⟩, ⟨"§ 10, stk. 1", "5", 2⟩, ⟨"§ 10, stk. 1", "9", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240121605
