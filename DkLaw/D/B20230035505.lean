import DkLaw.Basic

namespace DkLaw.D.B20230035505
open DkLaw

def law : Law :=
  ⟨"B20230035505", "/eli/lta/2023/355", "BEKH",
   "Bekendtgørelse om tilskud til modernisering af kvægstalde", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 8, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 4, []⟩ .leaf) "14" ⟨"active", 5, []⟩ .leaf)) "15" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 6, []⟩ .leaf) "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node (.node .leaf "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf))) "20" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 6, []⟩ (.node .leaf "23" ⟨"active", 7, []⟩ .leaf)) "24" ⟨"active", 1, []⟩ (.node (.node .leaf "25" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 5, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 10, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "10", 0⟩, ⟨"§ 3, stk. 3", "8", 2⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 2", "1", 0⟩, ⟨"§ 6, stk. 1", "4", 0⟩, ⟨"§ 7", "4", 0⟩, ⟨"§ 7", "6", 0⟩, ⟨"§ 8, stk. 1", "8", 3⟩, ⟨"§ 8, stk. 1", "8", 4⟩, ⟨"§ 8, stk. 1", "8", 5⟩, ⟨"§ 8, stk. 1", "8", 6⟩, ⟨"§ 8, stk. 1", "8", 7⟩, ⟨"§ 8, stk. 1", "8", 8⟩, ⟨"§ 8, stk. 1", "8", 9⟩, ⟨"§ 8, stk. 1", "8", 10⟩, ⟨"§ 8, stk. 1", "8", 2⟩, ⟨"§ 8, stk. 2", "1", 0⟩, ⟨"§ 8, stk. 3", "8", 4⟩, ⟨"§ 8, stk. 3", "8", 5⟩, ⟨"§ 8, stk. 3", "8", 6⟩, ⟨"§ 8, stk. 3", "8", 7⟩, ⟨"§ 8, stk. 3", "8", 8⟩, ⟨"§ 8, stk. 3", "8", 9⟩, ⟨"§ 8, stk. 4", "1", 0⟩, ⟨"§ 8, stk. 5", "6", 2⟩, ⟨"§ 8, stk. 9", "8", 2⟩, ⟨"§ 8, stk. 10", "8", 2⟩, ⟨"§ 9", "1", 0⟩, ⟨"§ 9", "10", 0⟩, ⟨"§ 9", "3", 2⟩, ⟨"§ 9", "8", 2⟩, ⟨"§ 10", "16", 4⟩, ⟨"§ 10", "16", 3⟩, ⟨"§ 11, stk. 1", "1", 0⟩, ⟨"§ 11, stk. 5", "11", 4⟩, ⟨"§ 11, stk. 5", "11", 1⟩, ⟨"§ 11, stk. 5", "11", 2⟩, ⟨"§ 11, stk. 7", "1", 0⟩, ⟨"§ 13, stk. 1", "16", 4⟩, ⟨"§ 14, stk. 1", "8", 0⟩, ⟨"§ 14, stk. 3", "15", 4⟩, ⟨"§ 15, stk. 1", "3", 0⟩, ⟨"§ 16, stk. 2", "9", 0⟩, ⟨"§ 16, stk. 2", "10", 0⟩, ⟨"§ 16, stk. 2", "11", 4⟩, ⟨"§ 18", "9", 0⟩, ⟨"§ 19, stk. 1", "10", 0⟩, ⟨"§ 20, stk. 1", "10", 0⟩, ⟨"§ 21", "10", 0⟩, ⟨"§ 22, stk. 1", "10", 0⟩, ⟨"§ 22, stk. 6", "10", 0⟩, ⟨"§ 23, stk. 3", "15", 2⟩, ⟨"§ 23, stk. 4", "15", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230035505
