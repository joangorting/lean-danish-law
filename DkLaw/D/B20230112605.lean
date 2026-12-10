import DkLaw.Basic

namespace DkLaw.D.B20230112605
open DkLaw

def law : Law :=
  ⟨"B20230112605", "/eli/lta/2023/1126", "BEKH",
   "Bekendtgørelse om farvning af gas- og dieselolier og petroleum", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 6, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 6, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf))) "3" ⟨"active", 7, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 5, []⟩ (.node .leaf "6" ⟨"active", 3, []⟩ .leaf)) "7" ⟨"active", 8, []⟩ (.node (.node .leaf "8" ⟨"active", 4, []⟩ .leaf) "9" ⟨"active", 8, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "9", 1⟩, ⟨"§ 1, stk. 3", "3", 2⟩, ⟨"§ 1, stk. 3", "3", 3⟩, ⟨"§ 1, stk. 5", "9", 1⟩, ⟨"§ 1, stk. 5", "1", 1⟩, ⟨"§ 1, stk. 6", "1", 5⟩, ⟨"§ 1, stk. 6", "8", 4⟩, ⟨"§ 3, stk. 4", "3", 2⟩, ⟨"§ 3, stk. 4", "3", 3⟩, ⟨"§ 3, stk. 5", "3", 2⟩, ⟨"§ 3, stk. 5", "3", 3⟩, ⟨"§ 3, stk. 6", "3", 1⟩, ⟨"§ 3, stk. 6", "3", 2⟩, ⟨"§ 3, stk. 6", "3", 3⟩, ⟨"§ 5, stk. 4", "5", 2⟩, ⟨"§ 7, stk. 1", "3", 0⟩, ⟨"§ 7, stk. 1", "8", 3⟩, ⟨"§ 7, stk. 8", "7", 2⟩, ⟨"§ 8, stk. 3", "3", 0⟩, ⟨"§ 8, stk. 3", "8", 4⟩, ⟨"§ 8, stk. 4", "3", 6⟩, ⟨"§ 9, stk. 1", "4", 1⟩, ⟨"§ 9, stk. 5", "3", 6⟩, ⟨"§ 11, stk. 6", "11", 3⟩, ⟨"§ 12, stk. 2", "1", 1⟩, ⟨"§ 12, stk. 2", "1", 3⟩, ⟨"§ 12, stk. 2", "1", 5⟩, ⟨"§ 12, stk. 2", "1", 6⟩, ⟨"§ 12, stk. 2", "3", 0⟩, ⟨"§ 12, stk. 2", "4", 0⟩, ⟨"§ 12, stk. 2", "6", 1⟩, ⟨"§ 12, stk. 2", "7", 1⟩, ⟨"§ 12, stk. 2", "7", 3⟩, ⟨"§ 12, stk. 2", "7", 5⟩, ⟨"§ 12, stk. 2", "7", 6⟩, ⟨"§ 12, stk. 2", "7", 7⟩, ⟨"§ 12, stk. 2", "7", 8⟩, ⟨"§ 12, stk. 2", "8", 1⟩, ⟨"§ 12, stk. 2", "8", 2⟩, ⟨"§ 12, stk. 2", "8", 3⟩, ⟨"§ 12, stk. 2", "9", 0⟩, ⟨"§ 12, stk. 2", "10", 0⟩, ⟨"§ 12, stk. 2", "11", 2⟩, ⟨"§ 12, stk. 2", "11", 4⟩, ⟨"§ 12, stk. 2", "13", 2⟩, ⟨"§ 12, stk. 2", "5", 0⟩, ⟨"§ 12, stk. 2", "6", 2⟩, ⟨"§ 13, stk. 1", "11", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230112605
