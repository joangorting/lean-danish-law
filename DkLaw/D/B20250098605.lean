import DkLaw.Basic

namespace DkLaw.D.B20250098605
open DkLaw

def law : Law :=
  ⟨"B20250098605", "/eli/lta/2025/986", "BEKH",
   "Bekendtgørelse om supplerende bestemmelser til forordning om batterier og udtjente batterier", "Batteribekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "15" ⟨"active", 4, []⟩ .leaf))) "16" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 4, []⟩ (.node .leaf "19" ⟨"active", 3, []⟩ .leaf)) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "20" ⟨"active", 8, []⟩ .leaf) "21" ⟨"active", 2, []⟩ (.node .leaf "22" ⟨"active", 5, []⟩ .leaf)))) "23" ⟨"active", 5, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 2, []⟩ .leaf) "25" ⟨"active", 1, []⟩ (.node .leaf "26" ⟨"active", 2, []⟩ .leaf)) "27" ⟨"active", 1, []⟩ (.node (.node .leaf "28" ⟨"active", 2, []⟩ .leaf) "29" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))) "30" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "31" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 5, []⟩ (.node (.node .leaf "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 6, stk. 5", "20", 1⟩, ⟨"§ 6, stk. 5", "20", 2⟩, ⟨"§ 9, stk. 1", "4", 0⟩, ⟨"§ 9, stk. 2", "4", 0⟩, ⟨"§ 10, stk. 2", "18", 2⟩, ⟨"§ 10, stk. 2", "19", 2⟩, ⟨"§ 10, stk. 3", "4", 0⟩, ⟨"§ 11", "4", 0⟩, ⟨"§ 12", "10", 0⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 15, stk. 3", "15", 1⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 17, stk. 1", "4", 0⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 18, stk. 3", "18", 1⟩, ⟨"§ 18, stk. 4", "4", 0⟩, ⟨"§ 19, stk. 1", "4", 0⟩, ⟨"§ 19, stk. 1", "11", 0⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 19, stk. 3", "19", 1⟩, ⟨"§ 20, stk. 2", "20", 1⟩, ⟨"§ 20, stk. 5", "22", 2⟩, ⟨"§ 20, stk. 5", "20", 3⟩, ⟨"§ 20, stk. 5", "20", 4⟩, ⟨"§ 20, stk. 6", "20", 3⟩, ⟨"§ 20, stk. 6", "20", 4⟩, ⟨"§ 20, stk. 7", "20", 3⟩, ⟨"§ 20, stk. 8", "20", 2⟩, ⟨"§ 20, stk. 8", "20", 4⟩, ⟨"§ 21, stk. 1", "20", 0⟩, ⟨"§ 21, stk. 2", "20", 3⟩, ⟨"§ 21, stk. 2", "20", 7⟩, ⟨"§ 22, stk. 1", "29", 1⟩, ⟨"§ 22, stk. 1", "6", 0⟩, ⟨"§ 22, stk. 1", "15", 0⟩, ⟨"§ 22, stk. 1", "10", 0⟩, ⟨"§ 22, stk. 1", "11", 0⟩, ⟨"§ 22, stk. 2", "22", 1⟩, ⟨"§ 22, stk. 3", "22", 1⟩, ⟨"§ 23, stk. 1", "22", 0⟩, ⟨"§ 23, stk. 2", "22", 0⟩, ⟨"§ 23, stk. 3", "23", 1⟩, ⟨"§ 23, stk. 4", "6", 4⟩, ⟨"§ 24, stk. 2", "24", 1⟩, ⟨"§ 26, stk. 2", "26", 1⟩, ⟨"§ 30, stk. 1", "4", 0⟩, ⟨"§ 30, stk. 1", "9", 0⟩, ⟨"§ 30, stk. 1", "11", 0⟩, ⟨"§ 30, stk. 1", "12", 0⟩, ⟨"§ 30, stk. 1", "17", 0⟩, ⟨"§ 30, stk. 1", "18", 0⟩, ⟨"§ 30, stk. 1", "19", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250098605
