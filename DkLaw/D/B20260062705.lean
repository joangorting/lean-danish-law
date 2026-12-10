import DkLaw.Basic

namespace DkLaw.D.B20260062705
open DkLaw

def law : Law :=
  ⟨"B20260062705", "/eli/lta/2026/627", "BEKH",
   "Bekendtgørelse om Ét Kontaktpunkt", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 6, []⟩ (.node .leaf "11" ⟨"active", 4, []⟩ .leaf)) "12" ⟨"active", 8, []⟩ (.node (.node .leaf "13" ⟨"active", 4, []⟩ .leaf) "14" ⟨"active", 6, []⟩ (.node .leaf "15" ⟨"active", 2, []⟩ .leaf))) "16" ⟨"active", 10, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node .leaf "19" ⟨"active", 1, []⟩ .leaf)) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "20" ⟨"active", 3, []⟩ .leaf) "21" ⟨"active", 3, []⟩ (.node .leaf "22" ⟨"active", 2, []⟩ .leaf)))) "23" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 4, []⟩ .leaf) "25" ⟨"active", 3, []⟩ (.node .leaf "26" ⟨"active", 1, []⟩ .leaf)) "27" ⟨"active", 1, []⟩ (.node (.node .leaf "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))) "30" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "31" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 5, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5", "2", 0⟩, ⟨"§ 6, stk. 1", "2", 0⟩, ⟨"§ 9, stk. 1", "8", 3⟩, ⟨"§ 9, stk. 1", "8", 4⟩, ⟨"§ 9, stk. 1", "8", 5⟩, ⟨"§ 9, stk. 2", "8", 3⟩, ⟨"§ 9, stk. 2", "8", 4⟩, ⟨"§ 9, stk. 2", "8", 5⟩, ⟨"§ 10, stk. 1", "2", 0⟩, ⟨"§ 10, stk. 2", "2", 0⟩, ⟨"§ 10, stk. 3", "2", 0⟩, ⟨"§ 10, stk. 6", "10", 2⟩, ⟨"§ 10, stk. 6", "10", 3⟩, ⟨"§ 10, stk. 6", "10", 4⟩, ⟨"§ 10, stk. 6", "10", 5⟩, ⟨"§ 12, stk. 1", "2", 0⟩, ⟨"§ 12, stk. 2", "2", 0⟩, ⟨"§ 12, stk. 3", "2", 0⟩, ⟨"§ 12, stk. 5", "2", 0⟩, ⟨"§ 12, stk. 6", "2", 0⟩, ⟨"§ 12, stk. 6", "13", 0⟩, ⟨"§ 13, stk. 1", "2", 0⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 14, stk. 1", "14", 2⟩, ⟨"§ 14, stk. 3", "14", 2⟩, ⟨"§ 14, stk. 5", "14", 4⟩, ⟨"§ 15, stk. 2", "14", 2⟩, ⟨"§ 16, stk. 7", "16", 5⟩, ⟨"§ 16, stk. 7", "16", 6⟩, ⟨"§ 17", "15", 0⟩, ⟨"§ 17", "16", 2⟩, ⟨"§ 17", "16", 3⟩, ⟨"§ 17", "16", 4⟩, ⟨"§ 17", "16", 5⟩, ⟨"§ 17", "16", 6⟩, ⟨"§ 17", "16", 7⟩, ⟨"§ 17", "16", 8⟩, ⟨"§ 17", "16", 9⟩, ⟨"§ 17", "16", 10⟩, ⟨"§ 20, stk. 1", "19", 0⟩, ⟨"§ 20, stk. 2", "20", 1⟩, ⟨"§ 20, stk. 3", "14", 0⟩, ⟨"§ 21, stk. 1", "4", 0⟩, ⟨"§ 23, stk. 2", "23", 1⟩, ⟨"§ 25, stk. 1", "14", 0⟩, ⟨"§ 25, stk. 1", "16", 0⟩, ⟨"§ 25, stk. 2", "25", 1⟩, ⟨"§ 28", "15", 0⟩, ⟨"§ 29", "25", 0⟩, ⟨"§ 29", "26", 0⟩, ⟨"§ 30, stk. 2", "30", 1⟩, ⟨"§ 31, stk. 2", "6", 0⟩, ⟨"§ 31, stk. 2", "11", 0⟩, ⟨"§ 31, stk. 2", "13", 0⟩, ⟨"§ 31, stk. 3", "10", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260062705
