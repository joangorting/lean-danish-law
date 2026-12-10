import DkLaw.Basic

namespace DkLaw.D.B20250042005
open DkLaw

def law : Law :=
  ⟨"B20250042005", "/eli/lta/2025/420", "BEKH",
   "Bekendtgørelse om rapportering af utilsigtede hændelser i sundhedsvæsenet m.v.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 0⟩, ⟨"§ 4", "1", 0⟩, ⟨"§ 4", "2", 0⟩, ⟨"§ 4", "5", 0⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 6, stk. 1", "4", 0⟩, ⟨"§ 6, stk. 1", "5", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 7", "9", 0⟩, ⟨"§ 7", "14", 0⟩, ⟨"§ 8", "9", 0⟩, ⟨"§ 8", "14", 0⟩, ⟨"§ 8", "15", 1⟩, ⟨"§ 8", "16", 0⟩, ⟨"§ 14", "9", 0⟩, ⟨"§ 14", "13", 0⟩, ⟨"§ 15, stk. 1", "5", 0⟩, ⟨"§ 15, stk. 1", "7", 0⟩, ⟨"§ 15, stk. 1", "9", 0⟩, ⟨"§ 15, stk. 1", "14", 0⟩, ⟨"§ 16", "15", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250042005
