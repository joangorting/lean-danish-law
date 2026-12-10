import DkLaw.Basic

namespace DkLaw.D.B20010065005
open DkLaw

def law : Law :=
  ⟨"B20010065005", "/eli/lta/2001/650", "BEKH",
   "Bekendtgørelse om deponeringsanlæg", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 5, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 5, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 3, []⟩ .leaf))) "16" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 2, []⟩ (.node .leaf "19" ⟨"active", 2, []⟩ .leaf)) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "20" ⟨"active", 7, []⟩ .leaf) "21" ⟨"active", 2, []⟩ (.node .leaf "22" ⟨"active", 3, []⟩ .leaf)))) "23" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 1, []⟩ .leaf) "25" ⟨"active", 2, []⟩ (.node .leaf "26" ⟨"active", 1, []⟩ .leaf)) "27" ⟨"active", 1, []⟩ (.node (.node .leaf "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))) "30" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "31" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 12, []⟩ .leaf)) "6" ⟨"active", 5, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 6, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 7", "5", 8⟩, ⟨"§ 6, stk. 1", "5", 2⟩, ⟨"§ 6, stk. 1", "5", 4⟩, ⟨"§ 6, stk. 1", "6", 2⟩, ⟨"§ 6, stk. 2", "5", 8⟩, ⟨"§ 6, stk. 2", "5", 4⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 6, stk. 4", "6", 2⟩, ⟨"§ 6, stk. 5", "7", 0⟩, ⟨"§ 6, stk. 5", "8", 0⟩, ⟨"§ 6, stk. 5", "5", 4⟩, ⟨"§ 8, stk. 1", "19", 1⟩, ⟨"§ 8, stk. 1", "19", 2⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 8, stk. 4", "8", 3⟩, ⟨"§ 8, stk. 4", "8", 1⟩, ⟨"§ 9", "13", 0⟩, ⟨"§ 10, stk. 2", "5", 4⟩, ⟨"§ 10, stk. 2", "19", 0⟩, ⟨"§ 10, stk. 3", "23", 0⟩, ⟨"§ 12, stk. 1", "11", 0⟩, ⟨"§ 13, stk. 1", "9", 0⟩, ⟨"§ 13, stk. 4", "13", 2⟩, ⟨"§ 13, stk. 4", "13", 3⟩, ⟨"§ 15, stk. 2", "11", 0⟩, ⟨"§ 15, stk. 2", "14", 0⟩, ⟨"§ 15, stk. 2", "12", 1⟩, ⟨"§ 15, stk. 3", "8", 3⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 16, stk. 3", "11", 3⟩, ⟨"§ 16, stk. 3", "12", 2⟩, ⟨"§ 17, stk. 1", "11", 2⟩, ⟨"§ 17, stk. 2", "11", 2⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 22, stk. 3", "27", 0⟩, ⟨"§ 28", "6", 2⟩, ⟨"§ 29, stk. 1", "6", 1⟩, ⟨"§ 29, stk. 1", "7", 0⟩, ⟨"§ 29, stk. 1", "11", 1⟩, ⟨"§ 29, stk. 1", "15", 1⟩, ⟨"§ 29, stk. 1", "16", 1⟩, ⟨"§ 29, stk. 1", "20", 1⟩, ⟨"§ 29, stk. 1", "20", 2⟩, ⟨"§ 29, stk. 1", "20", 3⟩, ⟨"§ 29, stk. 1", "20", 4⟩, ⟨"§ 29, stk. 1", "20", 5⟩, ⟨"§ 29, stk. 1", "21", 0⟩, ⟨"§ 29, stk. 1", "22", 2⟩, ⟨"§ 29, stk. 1", "23", 0⟩, ⟨"§ 29, stk. 1", "24", 0⟩, ⟨"§ 29, stk. 1", "25", 0⟩, ⟨"§ 30, stk. 2", "19", 0⟩, ⟨"§ 30, stk. 2", "8", 0⟩, ⟨"§ 30, stk. 3", "20", 0⟩, ⟨"§ 30, stk. 3", "21", 0⟩, ⟨"§ 30, stk. 4", "25", 0⟩, ⟨"§ 30, stk. 4", "8", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20010065005
