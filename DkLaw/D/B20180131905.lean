import DkLaw.Basic

namespace DkLaw.D.B20180131905
open DkLaw

def law : Law :=
  ⟨"B20180131905", "/eli/lta/2018/1319", "BEKH",
   "Bekendtgørelse om uddannelse m.v. af personer, der er ansvarlige for driften af minkfarme, samt uddannelse af personer, der fører direkte tilsyn med aflivning af pelsdyr i pelsdyrfarme", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "16" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 2, []⟩ (.node .leaf "19" ⟨"active", 1, []⟩ .leaf)) "2" ⟨"active", 2, []⟩ (.node (.node .leaf "20" ⟨"active", 4, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node .leaf "22" ⟨"active", 1, []⟩ .leaf)))) "23" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 1, []⟩ .leaf) "25" ⟨"active", 1, []⟩ (.node .leaf "26" ⟨"active", 1, []⟩ .leaf)) "27" ⟨"active", 1, []⟩ (.node (.node .leaf "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 6, []⟩ .leaf))) "30" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 5, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "5", 0⟩, ⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 2, stk. 1", "3", 0⟩, ⟨"§ 2, stk. 1", "4", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 2", "22", 0⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 3", "22", 0⟩, ⟨"§ 3, stk. 4", "3", 1⟩, ⟨"§ 3, stk. 6", "3", 5⟩, ⟨"§ 4, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 2", "3", 5⟩, ⟨"§ 4, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 1", "3", 0⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 2", "3", 1⟩, ⟨"§ 5, stk. 2", "3", 0⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 5, stk. 4", "5", 1⟩, ⟨"§ 5, stk. 4", "5", 2⟩, ⟨"§ 5, stk. 5", "3", 0⟩, ⟨"§ 5, stk. 5", "4", 0⟩, ⟨"§ 6, stk. 1", "5", 0⟩, ⟨"§ 7, stk. 1", "3", 1⟩, ⟨"§ 7, stk. 1", "3", 4⟩, ⟨"§ 7, stk. 1", "5", 1⟩, ⟨"§ 7, stk. 1", "5", 2⟩, ⟨"§ 7, stk. 1", "5", 0⟩, ⟨"§ 7, stk. 2", "5", 0⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 8", "1", 2⟩, ⟨"§ 9, stk. 1", "5", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 10", "1", 2⟩, ⟨"§ 10", "9", 1⟩, ⟨"§ 11", "22", 0⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 20, stk. 1", "14", 0⟩, ⟨"§ 20, stk. 3", "20", 1⟩, ⟨"§ 20, stk. 3", "20", 2⟩, ⟨"§ 22", "19", 0⟩, ⟨"§ 23", "22", 0⟩, ⟨"§ 29, stk. 1", "2", 1⟩, ⟨"§ 29, stk. 1", "3", 1⟩, ⟨"§ 29, stk. 1", "4", 0⟩, ⟨"§ 29, stk. 1", "5", 1⟩, ⟨"§ 29, stk. 1", "5", 2⟩, ⟨"§ 29, stk. 1", "5", 4⟩, ⟨"§ 29, stk. 1", "5", 5⟩, ⟨"§ 29, stk. 1", "6", 0⟩, ⟨"§ 29, stk. 1", "9", 1⟩, ⟨"§ 29, stk. 1", "11", 0⟩, ⟨"§ 29, stk. 1", "18", 0⟩, ⟨"§ 29, stk. 1", "26", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20180131905
