import DkLaw.Basic

namespace DkLaw.D.B20240071805
open DkLaw

def law : Law :=
  ⟨"B20240071805", "/eli/lta/2024/718", "BEKH",
   "Bekendtgørelse om værditabsordningen, salgsoptionsordningen og taksationsmyndigheden", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 5, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 2, []⟩ .leaf)) "19" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 6, []⟩ .leaf))) "21" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 6, []⟩ .leaf) "23" ⟨"active", 6, []⟩ (.node .leaf "24" ⟨"active", 5, []⟩ .leaf)) "25" ⟨"active", 4, []⟩ (.node (.node .leaf "26" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 6, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 6, []⟩ .leaf) "9" ⟨"active", 5, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 2", "6", 3⟩, ⟨"§ 6, stk. 6", "6", 1⟩, ⟨"§ 6, stk. 6", "6", 2⟩, ⟨"§ 6, stk. 6", "6", 3⟩, ⟨"§ 6, stk. 6", "6", 4⟩, ⟨"§ 6, stk. 6", "6", 5⟩, ⟨"§ 7, stk. 1", "5", 1⟩, ⟨"§ 8, stk. 3", "9", 4⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 8, stk. 4", "8", 5⟩, ⟨"§ 8, stk. 6", "8", 1⟩, ⟨"§ 9, stk. 4", "8", 3⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 11, stk. 2", "14", 1⟩, ⟨"§ 12, stk. 1", "8", 3⟩, ⟨"§ 13", "8", 3⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 19", "18", 0⟩, ⟨"§ 20, stk. 2", "20", 4⟩, ⟨"§ 20, stk. 2", "20", 5⟩, ⟨"§ 21, stk. 2", "21", 1⟩, ⟨"§ 24, stk. 3", "24", 1⟩, ⟨"§ 25, stk. 3", "25", 1⟩, ⟨"§ 25, stk. 4", "25", 1⟩, ⟨"§ 25, stk. 4", "25", 2⟩, ⟨"§ 25, stk. 4", "25", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240071805
