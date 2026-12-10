import DkLaw.Basic

namespace DkLaw.D.B20190109605
open DkLaw

def law : Law :=
  ⟨"B20190109605", "/eli/lta/2019/1096", "BEKH",
   "Bekendtgørelse om sygedagpengeforsikring for selvstændige erhvervsdrivende og private arbejdsgivere", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 3, []⟩ (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 3, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "17" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "18" ⟨"active", 2, []⟩ .leaf) "19" ⟨"active", 5, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node .leaf "20" ⟨"active", 4, []⟩ .leaf)) "21" ⟨"active", 2, []⟩ (.node (.node .leaf "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node .leaf "24" ⟨"active", 5, []⟩ .leaf)))) "25" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "26" ⟨"active", 1, []⟩ .leaf) "27" ⟨"active", 6, []⟩ .leaf) "28" ⟨"active", 4, []⟩ (.node .leaf "29" ⟨"active", 3, []⟩ .leaf)) "3" ⟨"active", 5, []⟩ (.node (.node .leaf "30" ⟨"active", 3, []⟩ .leaf) "31" ⟨"active", 1, []⟩ (.node .leaf "32" ⟨"active", 1, []⟩ .leaf))) "33" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "34" ⟨"active", 1, []⟩ .leaf) "35" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 3⟩, ⟨"§ 2, stk. 3", "2", 2⟩, ⟨"§ 3, stk. 4", "3", 1⟩, ⟨"§ 4, stk. 1", "14", 3⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 1", "3", 1⟩, ⟨"§ 6", "5", 1⟩, ⟨"§ 7, stk. 1", "5", 1⟩, ⟨"§ 7, stk. 1", "3", 2⟩, ⟨"§ 7, stk. 1", "3", 5⟩, ⟨"§ 7, stk. 1", "4", 1⟩, ⟨"§ 7, stk. 1", "4", 2⟩, ⟨"§ 7, stk. 2", "3", 5⟩, ⟨"§ 7, stk. 2", "4", 1⟩, ⟨"§ 9", "3", 3⟩, ⟨"§ 12", "10", 0⟩, ⟨"§ 12", "11", 0⟩, ⟨"§ 14, stk. 2", "3", 0⟩, ⟨"§ 14, stk. 2", "4", 0⟩, ⟨"§ 14, stk. 3", "10", 3⟩, ⟨"§ 16, stk. 2", "27", 3⟩, ⟨"§ 18, stk. 1", "17", 0⟩, ⟨"§ 18, stk. 1", "18", 2⟩, ⟨"§ 24, stk. 1", "28", 0⟩, ⟨"§ 24, stk. 4", "22", 0⟩, ⟨"§ 24, stk. 4", "19", 3⟩, ⟨"§ 25", "21", 2⟩, ⟨"§ 25", "23", 0⟩, ⟨"§ 25", "24", 5⟩, ⟨"§ 27, stk. 4", "16", 0⟩, ⟨"§ 28, stk. 1", "22", 0⟩, ⟨"§ 28, stk. 2", "28", 1⟩, ⟨"§ 28, stk. 3", "16", 1⟩, ⟨"§ 28, stk. 3", "29", 1⟩, ⟨"§ 28, stk. 3", "20", 4⟩, ⟨"§ 28, stk. 4", "28", 1⟩, ⟨"§ 29, stk. 2", "16", 1⟩, ⟨"§ 32", "30", 0⟩, ⟨"§ 32", "31", 0⟩, ⟨"§ 33, stk. 1", "16", 0⟩, ⟨"§ 34", "2", 1⟩, ⟨"§ 34", "2", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190109605
