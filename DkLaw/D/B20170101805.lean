import DkLaw.Basic

namespace DkLaw.D.B20170101805
open DkLaw

def law : Law :=
  ⟨"B20170101805", "/eli/lta/2017/1018", "BEKH",
   "Bekendtgørelse om fremtidsfuldmagter", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 2, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf))) "20" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node .leaf "23" ⟨"active", 3, []⟩ .leaf)) "24" ⟨"active", 1, []⟩ (.node (.node .leaf "25" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "3", 0⟩, ⟨"§ 1, stk. 1", "5", 0⟩, ⟨"§ 2, stk. 1", "3", 0⟩, ⟨"§ 2, stk. 1", "5", 0⟩, ⟨"§ 3", "4", 0⟩, ⟨"§ 3", "5", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 6", "4", 0⟩, ⟨"§ 6", "5", 0⟩, ⟨"§ 7", "3", 0⟩, ⟨"§ 7", "5", 0⟩, ⟨"§ 8", "3", 0⟩, ⟨"§ 8", "7", 0⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 11, stk. 3", "11", 1⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 18", "13", 0⟩, ⟨"§ 20", "22", 0⟩, ⟨"§ 22", "20", 0⟩, ⟨"§ 23, stk. 3", "23", 1⟩, ⟨"§ 24", "23", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20170101805
