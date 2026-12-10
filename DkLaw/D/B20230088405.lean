import DkLaw.Basic

namespace DkLaw.D.B20230088405
open DkLaw

def law : Law :=
  ⟨"B20230088405", "/eli/lta/2023/884", "BEKH",
   "Bekendtgørelse for Færøerne om indsattes adgang til fællesskab m.v. med andre indsatte i Færøerne Arrest (fællesskabsbekendtgørelsen)", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 4, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 6, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 5", "6", 1⟩, ⟨"§ 4, stk. 1", "8", 0⟩, ⟨"§ 4, stk. 1", "16", 0⟩, ⟨"§ 7", "5", 1⟩, ⟨"§ 7", "6", 0⟩, ⟨"§ 12, stk. 1", "9", 0⟩, ⟨"§ 12, stk. 1", "11", 0⟩, ⟨"§ 13", "9", 0⟩, ⟨"§ 13", "11", 0⟩, ⟨"§ 14, stk. 1", "9", 0⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 14, stk. 3", "9", 0⟩, ⟨"§ 15", "9", 0⟩, ⟨"§ 15", "11", 0⟩, ⟨"§ 16", "2", 0⟩, ⟨"§ 16", "9", 0⟩, ⟨"§ 16", "10", 0⟩, ⟨"§ 16", "14", 0⟩, ⟨"§ 17, stk. 3", "17", 1⟩, ⟨"§ 17, stk. 3", "17", 2⟩, ⟨"§ 18", "17", 1⟩, ⟨"§ 18", "17", 2⟩, ⟨"§ 18", "17", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230088405
