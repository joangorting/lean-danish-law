import DkLaw.Basic

namespace DkLaw.D.B20250168605
open DkLaw

def law : Law :=
  ⟨"B20250168605", "/eli/lta/2025/1686", "BEKH",
   "Bekendtgørelse om danskuddannelse til voksne udlændinge m.fl.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 5, []⟩ (.node (.node .leaf "13" ⟨"active", 9, []⟩ .leaf) "14" ⟨"active", 3, []⟩ (.node .leaf "15" ⟨"active", 5, []⟩ .leaf))) "16" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 7, []⟩ (.node .leaf "19" ⟨"active", 4, []⟩ .leaf)) "2" ⟨"active", 5, []⟩ (.node (.node .leaf "20" ⟨"active", 5, []⟩ .leaf) "21" ⟨"active", 2, []⟩ (.node .leaf "22" ⟨"active", 4, []⟩ .leaf)))) "23" ⟨"active", 8, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 4, []⟩ .leaf) "25" ⟨"active", 2, []⟩ (.node .leaf "26" ⟨"active", 1, []⟩ .leaf)) "27" ⟨"active", 1, []⟩ (.node (.node .leaf "28" ⟨"active", 2, []⟩ .leaf) "29" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 3, []⟩ .leaf))) "30" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 3, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 5, []⟩ .leaf)) "7" ⟨"active", 4, []⟩ (.node (.node .leaf "8" ⟨"active", 5, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 2, stk. 4", "2", 2⟩, ⟨"§ 2, stk. 5", "1", 1⟩, ⟨"§ 2, stk. 5", "2", 3⟩, ⟨"§ 2, stk. 5", "2", 4⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 6, stk. 1", "3", 1⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 4", "6", 1⟩, ⟨"§ 6, stk. 5", "6", 1⟩, ⟨"§ 7, stk. 1", "3", 2⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 7, stk. 4", "7", 1⟩, ⟨"§ 8, stk. 2", "15", 4⟩, ⟨"§ 8, stk. 4", "8", 5⟩, ⟨"§ 12, stk. 1", "17", 1⟩, ⟨"§ 12, stk. 3", "18", 1⟩, ⟨"§ 12, stk. 3", "18", 2⟩, ⟨"§ 12, stk. 3", "23", 2⟩, ⟨"§ 12, stk. 3", "23", 8⟩, ⟨"§ 12, stk. 3", "12", 2⟩, ⟨"§ 12, stk. 4", "12", 2⟩, ⟨"§ 13, stk. 7", "13", 6⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 18, stk. 3", "18", 2⟩, ⟨"§ 18, stk. 4", "18", 2⟩, ⟨"§ 18, stk. 5", "18", 1⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 19, stk. 4", "14", 3⟩, ⟨"§ 21, stk. 1", "18", 1⟩, ⟨"§ 23, stk. 3", "13", 6⟩, ⟨"§ 23, stk. 3", "13", 9⟩, ⟨"§ 23, stk. 5", "15", 2⟩, ⟨"§ 23, stk. 5", "23", 2⟩, ⟨"§ 23, stk. 5", "23", 3⟩, ⟨"§ 23, stk. 6", "23", 5⟩, ⟨"§ 24, stk. 2", "24", 1⟩, ⟨"§ 27", "3", 1⟩, ⟨"§ 27", "3", 2⟩, ⟨"§ 28, stk. 1", "27", 0⟩, ⟨"§ 28, stk. 2", "13", 6⟩, ⟨"§ 28, stk. 2", "13", 9⟩, ⟨"§ 28, stk. 2", "23", 3⟩, ⟨"§ 29, stk. 1", "27", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250168605
