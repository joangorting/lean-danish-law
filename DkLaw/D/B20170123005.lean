import DkLaw.Basic

namespace DkLaw.D.B20170123005
open DkLaw

def law : Law :=
  ⟨"B20170123005", "/eli/lta/2017/1230", "BEKH",
   "Bekendtgørelse om den kompetencegivende kloakmestereksamen", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 3, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 2, []⟩ (.node .leaf "21" ⟨"active", 2, []⟩ .leaf)) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "23" ⟨"active", 4, []⟩ .leaf) "24" ⟨"active", 1, []⟩ (.node .leaf "25" ⟨"active", 2, []⟩ .leaf)))) "26" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "27" ⟨"active", 3, []⟩ .leaf) "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "30" ⟨"active", 6, []⟩ (.node (.node (.node .leaf "31" ⟨"active", 1, []⟩ .leaf) "32" ⟨"active", 5, []⟩ .leaf) "33" ⟨"active", 4, []⟩ (.node .leaf "34" ⟨"active", 3, []⟩ .leaf))) "35" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "36" ⟨"active", 2, []⟩ .leaf) "37" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "6", 0⟩, ⟨"§ 4", "6", 0⟩, ⟨"§ 4", "10", 2⟩, ⟨"§ 4", "10", 3⟩, ⟨"§ 7", "6", 0⟩, ⟨"§ 9, stk. 2", "13", 3⟩, ⟨"§ 9, stk. 2", "14", 0⟩, ⟨"§ 9, stk. 3", "9", 2⟩, ⟨"§ 10, stk. 4", "10", 3⟩, ⟨"§ 14", "9", 2⟩, ⟨"§ 17, stk. 1", "17", 2⟩, ⟨"§ 17, stk. 1", "17", 3⟩, ⟨"§ 26, stk. 1", "25", 1⟩, ⟨"§ 26, stk. 2", "26", 1⟩, ⟨"§ 30, stk. 4", "18", 0⟩, ⟨"§ 34, stk. 1", "33", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20170123005
