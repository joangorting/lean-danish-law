import DkLaw.Basic

namespace DkLaw.D.B20190149305
open DkLaw

def law : Law :=
  ⟨"B20190149305", "/eli/lta/2019/1493", "BEKH",
   "Bekendtgørelse om tyresæd og inseminering af kvæg", "Tyresædsbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 5, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 2, []⟩ .leaf))) "16" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 2, []⟩ (.node .leaf "19" ⟨"active", 6, []⟩ .leaf)) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "20" ⟨"active", 3, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node .leaf "22" ⟨"active", 1, []⟩ .leaf)))) "23" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 1, []⟩ .leaf) "25" ⟨"active", 1, []⟩ (.node .leaf "26" ⟨"active", 1, []⟩ .leaf)) "27" ⟨"active", 1, []⟩ (.node (.node .leaf "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 4, []⟩ .leaf))) "30" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "31" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 5, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "2", 1⟩, ⟨"§ 3, stk. 4", "3", 1⟩, ⟨"§ 3, stk. 4", "3", 2⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 9, stk. 4", "9", 2⟩, ⟨"§ 9, stk. 4", "9", 3⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 10, stk. 5", "10", 1⟩, ⟨"§ 10, stk. 5", "10", 2⟩, ⟨"§ 10, stk. 5", "10", 3⟩, ⟨"§ 10, stk. 5", "10", 4⟩, ⟨"§ 17", "19", 2⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 19, stk. 6", "19", 5⟩, ⟨"§ 20, stk. 2", "20", 1⟩, ⟨"§ 25", "24", 0⟩, ⟨"§ 27", "24", 0⟩, ⟨"§ 29, stk. 2", "29", 1⟩, ⟨"§ 30, stk. 1", "3", 3⟩, ⟨"§ 30, stk. 1", "4", 0⟩, ⟨"§ 30, stk. 1", "5", 1⟩, ⟨"§ 30, stk. 1", "6", 0⟩, ⟨"§ 30, stk. 1", "10", 0⟩, ⟨"§ 30, stk. 1", "11", 1⟩, ⟨"§ 30, stk. 1", "12", 0⟩, ⟨"§ 30, stk. 1", "14", 0⟩, ⟨"§ 30, stk. 1", "15", 1⟩, ⟨"§ 30, stk. 1", "16", 1⟩, ⟨"§ 30, stk. 1", "16", 3⟩, ⟨"§ 30, stk. 1", "16", 4⟩, ⟨"§ 30, stk. 1", "17", 0⟩, ⟨"§ 30, stk. 1", "18", 0⟩, ⟨"§ 30, stk. 1", "19", 1⟩, ⟨"§ 30, stk. 1", "19", 2⟩, ⟨"§ 30, stk. 1", "19", 3⟩, ⟨"§ 30, stk. 1", "19", 5⟩, ⟨"§ 30, stk. 1", "19", 6⟩, ⟨"§ 30, stk. 1", "20", 0⟩, ⟨"§ 30, stk. 1", "29", 0⟩, ⟨"§ 30, stk. 1", "11", 2⟩, ⟨"§ 30, stk. 1", "19", 4⟩, ⟨"§ 30, stk. 1", "21", 0⟩, ⟨"§ 30, stk. 1", "25", 0⟩, ⟨"§ 30, stk. 1", "26", 0⟩, ⟨"§ 30, stk. 1", "8", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190149305
