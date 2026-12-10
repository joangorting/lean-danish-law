import DkLaw.Basic

namespace DkLaw.D.B20200174805
open DkLaw

def law : Law :=
  ⟨"B20200174805", "/eli/lta/2020/1748", "BEKH",
   "Bekendtgørelse om dyrevelfærdsmæssige mindstekrav til hold af slagtekalkuner", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 4, []⟩ (.node (.node .leaf "14" ⟨"active", 4, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "17" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "20" ⟨"active", 1, []⟩ .leaf)) "21" ⟨"active", 1, []⟩ (.node (.node .leaf "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 2, []⟩ (.node .leaf "24" ⟨"active", 1, []⟩ .leaf)))) "25" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "26" ⟨"active", 1, []⟩ .leaf) "27" ⟨"active", 2, []⟩ .leaf) "28" ⟨"active", 5, []⟩ (.node .leaf "29" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "30" ⟨"active", 1, []⟩ .leaf) "31" ⟨"active", 2, []⟩ (.node .leaf "32" ⟨"active", 1, []⟩ .leaf))) "33" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "34" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 14, stk. 3", "14", 1⟩, ⟨"§ 28, stk. 2", "28", 3⟩, ⟨"§ 28, stk. 2", "28", 4⟩, ⟨"§ 28, stk. 2", "28", 5⟩, ⟨"§ 29", "28", 3⟩, ⟨"§ 29", "28", 4⟩, ⟨"§ 29", "28", 5⟩, ⟨"§ 33, stk. 1", "3", 0⟩, ⟨"§ 33, stk. 1", "4", 1⟩, ⟨"§ 33, stk. 1", "4", 3⟩, ⟨"§ 33, stk. 1", "5", 0⟩, ⟨"§ 33, stk. 1", "12", 0⟩, ⟨"§ 33, stk. 1", "13", 1⟩, ⟨"§ 33, stk. 1", "13", 2⟩, ⟨"§ 33, stk. 1", "13", 3⟩, ⟨"§ 33, stk. 1", "14", 0⟩, ⟨"§ 33, stk. 1", "15", 1⟩, ⟨"§ 33, stk. 1", "15", 2⟩, ⟨"§ 33, stk. 1", "16", 0⟩, ⟨"§ 33, stk. 1", "22", 0⟩, ⟨"§ 33, stk. 1", "23", 1⟩, ⟨"§ 33, stk. 1", "23", 2⟩, ⟨"§ 33, stk. 1", "24", 0⟩, ⟨"§ 33, stk. 1", "25", 0⟩, ⟨"§ 33, stk. 1", "26", 0⟩, ⟨"§ 33, stk. 1", "27", 0⟩, ⟨"§ 33, stk. 1", "28", 2⟩, ⟨"§ 33, stk. 1", "28", 3⟩, ⟨"§ 33, stk. 1", "28", 4⟩, ⟨"§ 33, stk. 1", "28", 5⟩, ⟨"§ 33, stk. 1", "31", 1⟩, ⟨"§ 33, stk. 1", "32", 0⟩, ⟨"§ 33, stk. 1", "30", 0⟩, ⟨"§ 33, stk. 2", "33", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200174805
