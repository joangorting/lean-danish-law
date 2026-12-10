import DkLaw.Basic

namespace DkLaw.D.B20260060905
open DkLaw

def law : Law :=
  ⟨"B20260060905", "/eli/lta/2026/609", "BEKH",
   "Bekendtgørelse om arbejdets udførelse", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "16" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 2, []⟩ (.node .leaf "19" ⟨"active", 1, []⟩ .leaf)) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 2, []⟩ (.node .leaf "22" ⟨"active", 3, []⟩ .leaf)))) "23" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 4, []⟩ .leaf) "25" ⟨"active", 1, []⟩ (.node .leaf "26" ⟨"active", 1, []⟩ .leaf)) "27" ⟨"active", 1, []⟩ (.node (.node .leaf "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))) "30" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "31" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 8, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "7", 0⟩, ⟨"§ 1, stk. 2", "8", 7⟩, ⟨"§ 1, stk. 2", "10", 0⟩, ⟨"§ 1, stk. 2", "18", 0⟩, ⟨"§ 1, stk. 2", "23", 0⟩, ⟨"§ 1, stk. 2", "8", 8⟩, ⟨"§ 1, stk. 2", "7", 1⟩, ⟨"§ 1, stk. 2", "8", 0⟩, ⟨"§ 6, stk. 1", "4", 0⟩, ⟨"§ 6, stk. 1", "5", 0⟩, ⟨"§ 6, stk. 2", "4", 0⟩, ⟨"§ 6, stk. 2", "5", 0⟩, ⟨"§ 8, stk. 4", "8", 5⟩, ⟨"§ 8, stk. 4", "8", 6⟩, ⟨"§ 8, stk. 8", "8", 4⟩, ⟨"§ 12, stk. 2", "8", 4⟩, ⟨"§ 12, stk. 2", "8", 7⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 19", "18", 0⟩, ⟨"§ 22, stk. 2", "22", 1⟩, ⟨"§ 22, stk. 3", "22", 1⟩, ⟨"§ 23", "13", 0⟩, ⟨"§ 23", "16", 0⟩, ⟨"§ 24, stk. 4", "27", 0⟩, ⟨"§ 29, stk. 1", "4", 0⟩, ⟨"§ 29, stk. 1", "5", 0⟩, ⟨"§ 29, stk. 1", "7", 1⟩, ⟨"§ 29, stk. 1", "8", 1⟩, ⟨"§ 29, stk. 1", "8", 2⟩, ⟨"§ 29, stk. 1", "8", 3⟩, ⟨"§ 29, stk. 1", "8", 4⟩, ⟨"§ 29, stk. 1", "8", 7⟩, ⟨"§ 29, stk. 1", "8", 8⟩, ⟨"§ 29, stk. 1", "10", 0⟩, ⟨"§ 29, stk. 1", "23", 0⟩, ⟨"§ 29, stk. 2", "4", 0⟩, ⟨"§ 29, stk. 2", "5", 0⟩, ⟨"§ 29, stk. 2", "7", 1⟩, ⟨"§ 29, stk. 2", "8", 7⟩, ⟨"§ 29, stk. 2", "8", 8⟩, ⟨"§ 29, stk. 2", "10", 0⟩, ⟨"§ 29, stk. 2", "11", 0⟩, ⟨"§ 29, stk. 2", "13", 0⟩, ⟨"§ 29, stk. 2", "17", 0⟩, ⟨"§ 29, stk. 2", "22", 0⟩, ⟨"§ 29, stk. 2", "23", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260060905
