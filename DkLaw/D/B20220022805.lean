import DkLaw.Basic

namespace DkLaw.D.B20220022805
open DkLaw

def law : Law :=
  ⟨"B20220022805", "/eli/lta/2022/228", "BEKH",
   "Bekendtgørelse om svovlindholdet i faste og flydende brændstoffer", "Svovlbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 2, []⟩ .leaf))) "16" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 3, []⟩ .leaf) "18" ⟨"active", 3, []⟩ (.node .leaf "19" ⟨"active", 1, []⟩ .leaf)) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node .leaf "22" ⟨"active", 3, []⟩ .leaf)))) "23" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 3, []⟩ .leaf) "25" ⟨"active", 1, []⟩ (.node .leaf "26" ⟨"active", 4, []⟩ .leaf)) "27" ⟨"active", 2, []⟩ (.node (.node .leaf "28" ⟨"active", 2, []⟩ .leaf) "29" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))) "30" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "31" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 5, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 5, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "3", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 2", "4", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 6, stk. 2", "8", 0⟩, ⟨"§ 6, stk. 3", "8", 0⟩, ⟨"§ 6, stk. 4", "8", 0⟩, ⟨"§ 8, stk. 3", "6", 3⟩, ⟨"§ 9, stk. 1", "11", 0⟩, ⟨"§ 9, stk. 1", "12", 0⟩, ⟨"§ 10", "9", 1⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 13", "9", 0⟩, ⟨"§ 13", "12", 0⟩, ⟨"§ 15, stk. 1", "9", 0⟩, ⟨"§ 15, stk. 1", "12", 0⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 16, stk. 1", "15", 0⟩, ⟨"§ 17, stk. 1", "9", 0⟩, ⟨"§ 17, stk. 1", "12", 0⟩, ⟨"§ 17, stk. 2", "9", 0⟩, ⟨"§ 17, stk. 2", "12", 0⟩, ⟨"§ 20, stk. 1", "11", 0⟩, ⟨"§ 20, stk. 1", "15", 0⟩, ⟨"§ 20, stk. 1", "17", 0⟩, ⟨"§ 20, stk. 1", "30", 1⟩, ⟨"§ 20, stk. 2", "20", 1⟩, ⟨"§ 21", "11", 0⟩, ⟨"§ 21", "15", 0⟩, ⟨"§ 21", "17", 0⟩, ⟨"§ 22, stk. 2", "15", 0⟩, ⟨"§ 22, stk. 2", "17", 0⟩, ⟨"§ 23, stk. 1", "20", 0⟩, ⟨"§ 23, stk. 1", "22", 0⟩, ⟨"§ 24, stk. 1", "4", 0⟩, ⟨"§ 24, stk. 1", "5", 0⟩, ⟨"§ 24, stk. 3", "4", 0⟩, ⟨"§ 24, stk. 3", "24", 2⟩, ⟨"§ 25", "24", 1⟩, ⟨"§ 26, stk. 1", "6", 0⟩, ⟨"§ 26, stk. 1", "19", 0⟩, ⟨"§ 26, stk. 4", "26", 3⟩, ⟨"§ 27, stk. 1", "9", 0⟩, ⟨"§ 27, stk. 1", "12", 0⟩, ⟨"§ 28, stk. 2", "9", 0⟩, ⟨"§ 28, stk. 2", "11", 0⟩, ⟨"§ 28, stk. 2", "12", 0⟩, ⟨"§ 30, stk. 1", "4", 0⟩, ⟨"§ 30, stk. 1", "9", 0⟩, ⟨"§ 30, stk. 1", "12", 0⟩, ⟨"§ 30, stk. 1", "5", 0⟩, ⟨"§ 30, stk. 1", "15", 0⟩, ⟨"§ 30, stk. 1", "6", 0⟩, ⟨"§ 30, stk. 1", "17", 0⟩, ⟨"§ 30, stk. 1", "9", 2⟩, ⟨"§ 30, stk. 1", "6", 1⟩, ⟨"§ 30, stk. 1", "6", 2⟩, ⟨"§ 30, stk. 1", "6", 3⟩, ⟨"§ 30, stk. 1", "6", 4⟩, ⟨"§ 30, stk. 1", "7", 0⟩, ⟨"§ 30, stk. 1", "8", 0⟩, ⟨"§ 30, stk. 1", "13", 0⟩, ⟨"§ 30, stk. 1", "16", 2⟩, ⟨"§ 30, stk. 1", "19", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220022805
