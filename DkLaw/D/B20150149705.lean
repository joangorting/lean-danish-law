import DkLaw.Basic

namespace DkLaw.D.B20150149705
open DkLaw

def law : Law :=
  ⟨"B20150149705", "/eli/lta/2015/1497", "BEKH",
   "Bekendtgørelse om opdræt af hjortedyr", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 3, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 4, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf))) "20" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 2, []⟩ .leaf) "23" ⟨"active", 2, []⟩ (.node (.node .leaf "24" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 4, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "5", 0⟩, ⟨"§ 1, stk. 3", "11", 0⟩, ⟨"§ 1, stk. 3", "21", 0⟩, ⟨"§ 1, stk. 3", "22", 2⟩, ⟨"§ 1, stk. 3", "6", 0⟩, ⟨"§ 1, stk. 3", "10", 0⟩, ⟨"§ 5, stk. 2", "6", 0⟩, ⟨"§ 5, stk. 2", "11", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 12", "6", 0⟩, ⟨"§ 12", "11", 0⟩, ⟨"§ 20, stk. 2", "20", 1⟩, ⟨"§ 23, stk. 1", "3", 0⟩, ⟨"§ 23, stk. 1", "4", 0⟩, ⟨"§ 23, stk. 1", "5", 1⟩, ⟨"§ 23, stk. 1", "6", 1⟩, ⟨"§ 23, stk. 1", "7", 0⟩, ⟨"§ 23, stk. 1", "9", 0⟩, ⟨"§ 23, stk. 1", "10", 1⟩, ⟨"§ 23, stk. 1", "10", 2⟩, ⟨"§ 23, stk. 1", "11", 1⟩, ⟨"§ 23, stk. 1", "13", 0⟩, ⟨"§ 23, stk. 1", "14", 1⟩, ⟨"§ 23, stk. 1", "14", 2⟩, ⟨"§ 23, stk. 1", "15", 0⟩, ⟨"§ 23, stk. 1", "16", 0⟩, ⟨"§ 23, stk. 1", "17", 2⟩, ⟨"§ 23, stk. 1", "17", 4⟩, ⟨"§ 23, stk. 1", "18", 0⟩, ⟨"§ 23, stk. 1", "20", 0⟩, ⟨"§ 23, stk. 1", "2", 2⟩, ⟨"§ 23, stk. 1", "6", 2⟩, ⟨"§ 23, stk. 1", "14", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20150149705
