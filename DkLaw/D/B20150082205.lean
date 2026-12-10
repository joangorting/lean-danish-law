import DkLaw.Basic

namespace DkLaw.D.B20150082205
open DkLaw

def law : Law :=
  ⟨"B20150082205", "/eli/lta/2015/822", "BEKH",
   "Bekendtgørelse om afviklingsforanstaltninger", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 6, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 5, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 4, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "16" ⟨"active", 4, []⟩ .leaf))) "17" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "18" ⟨"active", 3, []⟩ .leaf) "19" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "20" ⟨"active", 2, []⟩ .leaf)) "21" ⟨"active", 1, []⟩ (.node (.node .leaf "22" ⟨"active", 5, []⟩ .leaf) "23" ⟨"active", 4, []⟩ (.node .leaf "24" ⟨"active", 5, []⟩ .leaf)))) "25" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "26" ⟨"active", 3, []⟩ .leaf) "27" ⟨"active", 3, []⟩ .leaf) "28" ⟨"active", 2, []⟩ (.node .leaf "29" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 2, []⟩ (.node (.node .leaf "30" ⟨"active", 1, []⟩ .leaf) "31" ⟨"active", 1, []⟩ (.node .leaf "32" ⟨"active", 4, []⟩ .leaf))) "33" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "34" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 5, []⟩ (.node .leaf "5" ⟨"active", 5, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 0⟩, ⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 4, stk. 4", "4", 1⟩, ⟨"§ 5, stk. 2", "4", 1⟩, ⟨"§ 7, stk. 2", "5", 2⟩, ⟨"§ 7, stk. 3", "10", 2⟩, ⟨"§ 7, stk. 3", "5", 2⟩, ⟨"§ 7, stk. 4", "7", 3⟩, ⟨"§ 8, stk. 3", "4", 0⟩, ⟨"§ 8, stk. 3", "7", 0⟩, ⟨"§ 9", "7", 0⟩, ⟨"§ 10, stk. 2", "7", 3⟩, ⟨"§ 10, stk. 2", "11", 2⟩, ⟨"§ 10, stk. 2", "11", 3⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 10, stk. 3", "10", 2⟩, ⟨"§ 10, stk. 4", "10", 1⟩, ⟨"§ 10, stk. 5", "10", 1⟩, ⟨"§ 12, stk. 3", "12", 1⟩, ⟨"§ 12, stk. 4", "12", 1⟩, ⟨"§ 12, stk. 4", "12", 3⟩, ⟨"§ 12, stk. 5", "12", 1⟩, ⟨"§ 13", "14", 0⟩, ⟨"§ 13", "18", 0⟩, ⟨"§ 14, stk. 3", "14", 1⟩, ⟨"§ 14, stk. 3", "14", 2⟩, ⟨"§ 14, stk. 4", "17", 0⟩, ⟨"§ 14, stk. 4", "21", 0⟩, ⟨"§ 14, stk. 4", "14", 1⟩, ⟨"§ 17, stk. 3", "17", 1⟩, ⟨"§ 17, stk. 3", "17", 2⟩, ⟨"§ 18, stk. 1", "17", 1⟩, ⟨"§ 18, stk. 2", "12", 4⟩, ⟨"§ 18, stk. 3", "17", 1⟩, ⟨"§ 19, stk. 1", "17", 1⟩, ⟨"§ 19, stk. 3", "17", 1⟩, ⟨"§ 20, stk. 1", "17", 1⟩, ⟨"§ 22, stk. 2", "22", 1⟩, ⟨"§ 22, stk. 4", "22", 1⟩, ⟨"§ 22, stk. 5", "24", 0⟩, ⟨"§ 23, stk. 1", "22", 1⟩, ⟨"§ 23, stk. 3", "23", 2⟩, ⟨"§ 23, stk. 4", "18", 0⟩, ⟨"§ 24, stk. 1", "22", 1⟩, ⟨"§ 24, stk. 3", "24", 1⟩, ⟨"§ 24, stk. 3", "24", 2⟩, ⟨"§ 24, stk. 5", "22", 1⟩, ⟨"§ 25, stk. 1", "24", 0⟩, ⟨"§ 32, stk. 1", "31", 0⟩, ⟨"§ 32, stk. 3", "31", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20150082205
