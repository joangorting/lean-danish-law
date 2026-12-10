import DkLaw.Basic

namespace DkLaw.D.B20190109805
open DkLaw

def law : Law :=
  ⟨"B20190109805", "/eli/lta/2019/1098", "BEKH",
   "Bekendtgørelse om formidlingstilskud til nedbringelse af billetpriser", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 5, []⟩ (.node (.node .leaf "12" ⟨"active", 3, []⟩ .leaf) "13" ⟨"active", 5, []⟩ .leaf)) "14" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 4, []⟩ .leaf) "17" ⟨"active", 3, []⟩ (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 8, []⟩ .leaf))) "2" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 3, []⟩ .leaf) "21" ⟨"active", 3, []⟩ .leaf) "22" ⟨"active", 3, []⟩ (.node (.node .leaf "23" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 5, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "3", 2⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 4, stk. 2", "6", 0⟩, ⟨"§ 4, stk. 2", "10", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 5", "4", 1⟩, ⟨"§ 5", "2", 0⟩, ⟨"§ 7, stk. 1", "19", 1⟩, ⟨"§ 7, stk. 3", "19", 1⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 7, stk. 3", "7", 2⟩, ⟨"§ 7, stk. 4", "7", 3⟩, ⟨"§ 7, stk. 4", "13", 3⟩, ⟨"§ 7, stk. 4", "13", 4⟩, ⟨"§ 7, stk. 4", "7", 2⟩, ⟨"§ 7, stk. 5", "7", 1⟩, ⟨"§ 10", "3", 2⟩, ⟨"§ 10", "3", 3⟩, ⟨"§ 11, stk. 5", "11", 4⟩, ⟨"§ 12, stk. 1", "11", 1⟩, ⟨"§ 12, stk. 1", "11", 2⟩, ⟨"§ 12, stk. 3", "12", 1⟩, ⟨"§ 13, stk. 1", "11", 1⟩, ⟨"§ 13, stk. 1", "11", 2⟩, ⟨"§ 13, stk. 1", "12", 0⟩, ⟨"§ 13, stk. 1", "13", 2⟩, ⟨"§ 13, stk. 3", "10", 0⟩, ⟨"§ 13, stk. 3", "13", 1⟩, ⟨"§ 13, stk. 3", "13", 2⟩, ⟨"§ 13, stk. 4", "13", 1⟩, ⟨"§ 13, stk. 4", "13", 2⟩, ⟨"§ 13, stk. 4", "11", 2⟩, ⟨"§ 13, stk. 5", "7", 3⟩, ⟨"§ 13, stk. 5", "13", 3⟩, ⟨"§ 13, stk. 5", "13", 4⟩, ⟨"§ 13, stk. 5", "13", 2⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 14, stk. 3", "19", 1⟩, ⟨"§ 17, stk. 1", "16", 1⟩, ⟨"§ 17, stk. 2", "16", 2⟩, ⟨"§ 17, stk. 2", "16", 3⟩, ⟨"§ 17, stk. 3", "16", 4⟩, ⟨"§ 18", "4", 1⟩, ⟨"§ 18", "11", 2⟩, ⟨"§ 18", "11", 3⟩, ⟨"§ 19, stk. 3", "19", 2⟩, ⟨"§ 19, stk. 4", "4", 1⟩, ⟨"§ 19, stk. 5", "4", 1⟩, ⟨"§ 19, stk. 5", "7", 5⟩, ⟨"§ 19, stk. 5", "11", 4⟩, ⟨"§ 19, stk. 6", "4", 1⟩, ⟨"§ 19, stk. 7", "4", 1⟩, ⟨"§ 19, stk. 7", "19", 2⟩, ⟨"§ 19, stk. 7", "19", 5⟩, ⟨"§ 19, stk. 7", "19", 6⟩, ⟨"§ 20, stk. 1", "4", 1⟩, ⟨"§ 20, stk. 2", "4", 1⟩, ⟨"§ 20, stk. 3", "11", 2⟩, ⟨"§ 20, stk. 3", "11", 3⟩, ⟨"§ 21, stk. 2", "11", 2⟩, ⟨"§ 21, stk. 2", "11", 3⟩, ⟨"§ 21, stk. 3", "4", 1⟩, ⟨"§ 22, stk. 2", "14", 2⟩, ⟨"§ 22, stk. 2", "14", 3⟩, ⟨"§ 22, stk. 2", "14", 4⟩, ⟨"§ 23, stk. 1", "4", 0⟩, ⟨"§ 23, stk. 2", "4", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190109805
