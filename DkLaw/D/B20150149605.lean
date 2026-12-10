import DkLaw.Basic

namespace DkLaw.D.B20150149605
open DkLaw

def law : Law :=
  ⟨"B20150149605", "/eli/lta/2015/1496", "BEKH",
   "Bekendtgørelse om opdræt af fjervildt", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 4, []⟩ .leaf) "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 4, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 1, []⟩ (.node .leaf "21" ⟨"active", 2, []⟩ .leaf)) "22" ⟨"active", 2, []⟩ (.node (.node .leaf "23" ⟨"active", 3, []⟩ .leaf) "24" ⟨"active", 1, []⟩ (.node .leaf "25" ⟨"active", 4, []⟩ .leaf)))) "26" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "27" ⟨"active", 4, []⟩ .leaf) "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "30" ⟨"active", 1, []⟩ (.node (.node .leaf "31" ⟨"active", 3, []⟩ .leaf) "32" ⟨"active", 2, []⟩ (.node .leaf "33" ⟨"active", 3, []⟩ .leaf))) "34" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "35" ⟨"active", 3, []⟩ .leaf) "36" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 5, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "32", 0⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 7, stk. 1", "4", 0⟩, ⟨"§ 7, stk. 1", "6", 0⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 9, stk. 2", "10", 0⟩, ⟨"§ 9, stk. 2", "11", 0⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 15, stk. 1", "12", 0⟩, ⟨"§ 15, stk. 1", "14", 0⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 17", "9", 0⟩, ⟨"§ 17", "14", 0⟩, ⟨"§ 17", "16", 0⟩, ⟨"§ 17", "16", 2⟩, ⟨"§ 21, stk. 1", "19", 0⟩, ⟨"§ 23, stk. 1", "19", 0⟩, ⟨"§ 23, stk. 2", "23", 1⟩, ⟨"§ 31, stk. 2", "1", 1⟩, ⟨"§ 33, stk. 2", "33", 1⟩, ⟨"§ 35, stk. 1", "2", 0⟩, ⟨"§ 35, stk. 1", "12", 0⟩, ⟨"§ 35, stk. 1", "13", 1⟩, ⟨"§ 35, stk. 1", "14", 0⟩, ⟨"§ 35, stk. 1", "16", 0⟩, ⟨"§ 35, stk. 1", "18", 0⟩, ⟨"§ 35, stk. 1", "26", 0⟩, ⟨"§ 35, stk. 1", "27", 1⟩, ⟨"§ 35, stk. 1", "27", 2⟩, ⟨"§ 35, stk. 1", "27", 3⟩, ⟨"§ 35, stk. 1", "28", 0⟩, ⟨"§ 35, stk. 1", "30", 0⟩, ⟨"§ 35, stk. 1", "31", 1⟩, ⟨"§ 35, stk. 1", "32", 0⟩, ⟨"§ 35, stk. 1", "33", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20150149605
