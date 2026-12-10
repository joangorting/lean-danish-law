import DkLaw.Basic

namespace DkLaw.D.B20260075305
open DkLaw

def law : Law :=
  ⟨"B20260075305", "/eli/lta/2026/753", "BEKH",
   "Bekendtgørelse om prøver vedrørende udførelse af erklæringsopgaver om bæredygtighedsrapportering", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node .leaf "12" ⟨"active", 6, []⟩ .leaf)) "13" ⟨"active", 5, []⟩ (.node (.node .leaf "14" ⟨"active", 5, []⟩ .leaf) "15" ⟨"active", 5, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "17" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 5, []⟩ .leaf) "3" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 4, []⟩ (.node .leaf "5" ⟨"active", 4, []⟩ .leaf)) "6" ⟨"active", 5, []⟩ (.node (.node .leaf "7" ⟨"active", 5, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 1, stk. 5", "1", 1⟩, ⟨"§ 2, stk. 1", "1", 1⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 4", "1", 1⟩, ⟨"§ 3, stk. 1", "1", 1⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 1", "1", 1⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 5, stk. 1", "1", 1⟩, ⟨"§ 6, stk. 1", "1", 1⟩, ⟨"§ 7, stk. 1", "1", 1⟩, ⟨"§ 8, stk. 1", "1", 1⟩, ⟨"§ 8, stk. 1", "7", 1⟩, ⟨"§ 9, stk. 1", "1", 1⟩, ⟨"§ 9, stk. 1", "7", 1⟩, ⟨"§ 10, stk. 1", "1", 1⟩, ⟨"§ 11, stk. 1", "1", 1⟩, ⟨"§ 11, stk. 2", "1", 0⟩, ⟨"§ 11, stk. 4", "15", 0⟩, ⟨"§ 12, stk. 1", "1", 0⟩, ⟨"§ 12, stk. 1", "11", 2⟩, ⟨"§ 12, stk. 1", "2", 0⟩, ⟨"§ 12, stk. 1", "3", 0⟩, ⟨"§ 12, stk. 1", "5", 1⟩, ⟨"§ 12, stk. 1", "6", 1⟩, ⟨"§ 12, stk. 2", "1", 0⟩, ⟨"§ 12, stk. 3", "1", 0⟩, ⟨"§ 13, stk. 4", "13", 3⟩, ⟨"§ 14, stk. 1", "1", 1⟩, ⟨"§ 14, stk. 5", "14", 1⟩, ⟨"§ 15, stk. 2", "1", 0⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 15, stk. 3", "1", 1⟩, ⟨"§ 15, stk. 3", "15", 2⟩, ⟨"§ 15, stk. 4", "15", 2⟩, ⟨"§ 15, stk. 5", "15", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260075305
