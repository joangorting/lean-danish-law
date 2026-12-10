import DkLaw.Basic

namespace DkLaw.D.A20240165330
open DkLaw

def law : Law :=
  ⟨"A20240165330", "/eli/lta/2024/1653", "LOVH",
   "Lov om ældretilsyn", "Ældretilsynsloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 2, []⟩ (.node .leaf "17" ⟨"active", 3, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 5, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "4", 3⟩, ⟨"§ 1, stk. 2", "7", 1⟩, ⟨"§ 1, stk. 2", "7", 2⟩, ⟨"§ 1, stk. 2", "7", 3⟩, ⟨"§ 4, stk. 1", "2", 0⟩, ⟨"§ 4, stk. 1", "7", 1⟩, ⟨"§ 4, stk. 1", "7", 2⟩, ⟨"§ 4, stk. 1", "7", 3⟩, ⟨"§ 4, stk. 1", "4", 2⟩, ⟨"§ 4, stk. 1", "4", 3⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 6, stk. 2", "4", 3⟩, ⟨"§ 6, stk. 2", "5", 0⟩, ⟨"§ 6, stk. 2", "7", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 7, stk. 4", "7", 1⟩, ⟨"§ 8, stk. 1", "2", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 9, stk. 1", "2", 0⟩, ⟨"§ 9, stk. 1", "7", 3⟩, ⟨"§ 9, stk. 1", "4", 3⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 10, stk. 1", "2", 0⟩, ⟨"§ 10, stk. 1", "7", 3⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 12", "11", 0⟩, ⟨"§ 13", "10", 0⟩, ⟨"§ 13", "12", 0⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 15, stk. 2", "1", 0⟩, ⟨"§ 15, stk. 2", "2", 0⟩, ⟨"§ 15, stk. 2", "4", 0⟩, ⟨"§ 15, stk. 2", "14", 0⟩, ⟨"§ 16, stk. 2", "6", 1⟩, ⟨"§ 17, stk. 1", "1", 0⟩, ⟨"§ 17, stk. 2", "17", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20240165330
