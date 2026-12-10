import DkLaw.Basic

namespace DkLaw.D.B20250136205
open DkLaw

def law : Law :=
  ⟨"B20250136205", "/eli/lta/2025/1362", "BEKH",
   "Bekendtgørelse om regulering af erstatnings- og forsikringsbeløb i henhold til jernbaneloven", "",
   (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "4", 2⟩, ⟨"§ 1, stk. 2", "4", 3⟩, ⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 1, stk. 3", "1", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1, stk. 2", "§ 4, stk. 3", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250136205
