import DkLaw.Basic

namespace DkLaw.D.B20240110005
open DkLaw

def law : Law :=
  ⟨"B20240110005", "/eli/lta/2024/1100", "BEKH",
   "Bekendtgørelse om statsligt, resultatafhængigt tilskud i 2024 til regionernes sundhedsvæsen (Nærhedsfinansiering)", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 4, []⟩ .leaf)) "6" ⟨"active", 6, []⟩ (.node (.node .leaf "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 0⟩, ⟨"§ 3, stk. 1", "5", 0⟩, ⟨"§ 4, stk. 1", "5", 0⟩, ⟨"§ 6, stk. 1", "5", 1⟩, ⟨"§ 6, stk. 1", "5", 2⟩, ⟨"§ 6, stk. 1", "5", 3⟩, ⟨"§ 6, stk. 1", "5", 4⟩, ⟨"§ 6, stk. 2", "5", 1⟩, ⟨"§ 6, stk. 2", "5", 2⟩, ⟨"§ 6, stk. 3", "5", 3⟩, ⟨"§ 6, stk. 3", "5", 4⟩, ⟨"§ 6, stk. 4", "5", 1⟩, ⟨"§ 6, stk. 4", "5", 2⟩, ⟨"§ 6, stk. 4", "5", 3⟩, ⟨"§ 6, stk. 5", "5", 4⟩, ⟨"§ 7, stk. 1", "5", 1⟩, ⟨"§ 7, stk. 1", "5", 2⟩, ⟨"§ 7, stk. 1", "5", 3⟩, ⟨"§ 7, stk. 1", "5", 4⟩, ⟨"§ 7, stk. 2", "5", 1⟩, ⟨"§ 7, stk. 2", "5", 2⟩, ⟨"§ 7, stk. 2", "5", 3⟩, ⟨"§ 7, stk. 2", "5", 4⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 7, stk. 3", "5", 1⟩, ⟨"§ 7, stk. 3", "5", 2⟩, ⟨"§ 7, stk. 3", "5", 3⟩, ⟨"§ 7, stk. 3", "5", 4⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 7, stk. 3", "7", 2⟩, ⟨"§ 7, stk. 4", "5", 1⟩, ⟨"§ 7, stk. 4", "5", 4⟩, ⟨"§ 7, stk. 4", "7", 1⟩, ⟨"§ 7, stk. 4", "7", 2⟩, ⟨"§ 7, stk. 4", "7", 3⟩, ⟨"§ 8", "5", 1⟩, ⟨"§ 8", "5", 2⟩, ⟨"§ 8", "5", 3⟩, ⟨"§ 8", "5", 4⟩, ⟨"§ 10, stk. 1", "2", 0⟩, ⟨"§ 11, stk. 1", "6", 0⟩, ⟨"§ 13, stk. 1", "9", 0⟩, ⟨"§ 13, stk. 2", "9", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240110005
