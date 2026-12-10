import DkLaw.Basic

namespace DkLaw.D.B20250181705
open DkLaw

def law : Law :=
  ⟨"B20250181705", "/eli/lta/2025/1817", "BEKH",
   "Bekendtgørelse om økonomiske og administrative forhold for modtagere af driftstilskud fra Kulturministeriet", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node (.node .leaf "12" ⟨"active", 6, []⟩ .leaf) "13" ⟨"active", 4, []⟩ .leaf)) "14" ⟨"active", 6, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 4, []⟩ (.node .leaf "18" ⟨"active", 6, []⟩ .leaf))) "19" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 8, []⟩ (.node .leaf "4" ⟨"active", 5, []⟩ .leaf)) "5" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 6, []⟩ .leaf) "7" ⟨"active", 7, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 5, stk. 2", "6", 3⟩, ⟨"§ 5, stk. 2", "6", 4⟩, ⟨"§ 5, stk. 2", "7", 0⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 5, stk. 4", "6", 3⟩, ⟨"§ 5, stk. 4", "6", 4⟩, ⟨"§ 5, stk. 4", "7", 0⟩, ⟨"§ 5, stk. 4", "5", 1⟩, ⟨"§ 6, stk. 1", "11", 0⟩, ⟨"§ 6, stk. 1", "14", 0⟩, ⟨"§ 7, stk. 3", "10", 0⟩, ⟨"§ 7, stk. 3", "14", 0⟩, ⟨"§ 7, stk. 5", "7", 3⟩, ⟨"§ 7, stk. 5", "7", 4⟩, ⟨"§ 10, stk. 1", "11", 0⟩, ⟨"§ 10, stk. 1", "14", 0⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 11, stk. 1", "12", 0⟩, ⟨"§ 11, stk. 1", "14", 0⟩, ⟨"§ 12, stk. 4", "7", 4⟩, ⟨"§ 13, stk. 4", "11", 0⟩, ⟨"§ 13, stk. 4", "14", 0⟩, ⟨"§ 15", "10", 0⟩, ⟨"§ 15", "14", 0⟩, ⟨"§ 17, stk. 1", "1", 0⟩, ⟨"§ 18, stk. 1", "17", 0⟩, ⟨"§ 18, stk. 4", "18", 2⟩, ⟨"§ 20", "1", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250181705
