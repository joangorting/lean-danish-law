import DkLaw.Basic

namespace DkLaw.D.B20250105105
open DkLaw

def law : Law :=
  ⟨"B20250105105", "/eli/lta/2025/1051", "BEKH",
   "Bekendtgørelse om opgørelse af den virksomhedsspecifikke kontracykliske buffersats, de maksimale udlodningsbeløb og indholdet af en kapitalbevaringsplan for visse finansielle virksomheder", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 5, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 5, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "6", 0⟩, ⟨"§ 1, stk. 2", "7", 0⟩, ⟨"§ 3, stk. 1", "3", 2⟩, ⟨"§ 3, stk. 1", "3", 3⟩, ⟨"§ 3, stk. 1", "3", 1⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 1", "4", 3⟩, ⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 4, stk. 4", "4", 5⟩, ⟨"§ 6, stk. 1", "6", 3⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 6, stk. 4", "6", 5⟩, ⟨"§ 8, stk. 1", "4", 2⟩, ⟨"§ 8, stk. 1", "6", 2⟩, ⟨"§ 8, stk. 4", "8", 1⟩, ⟨"§ 9, stk. 1", "3", 1⟩, ⟨"§ 9, stk. 1", "3", 2⟩, ⟨"§ 9, stk. 1", "5", 0⟩, ⟨"§ 9, stk. 1", "7", 0⟩, ⟨"§ 9, stk. 1", "8", 1⟩, ⟨"§ 9, stk. 1", "8", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250105105
