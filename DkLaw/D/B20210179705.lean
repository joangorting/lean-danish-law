import DkLaw.Basic

namespace DkLaw.D.B20210179705
open DkLaw

def law : Law :=
  ⟨"B20210179705", "/eli/lta/2021/1797", "BEKH",
   "Bekendtgørelse om godkendelse som fest- eller scenefyrværker", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 3, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf))) "20" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 3, []⟩ .leaf) "22" ⟨"active", 2, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node (.node .leaf "24" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 4, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 7", "6", 0⟩, ⟨"§ 8, stk. 1", "8", 3⟩, ⟨"§ 8, stk. 1", "8", 4⟩, ⟨"§ 8, stk. 2", "6", 0⟩, ⟨"§ 8, stk. 2", "9", 1⟩, ⟨"§ 9, stk. 1", "6", 0⟩, ⟨"§ 9, stk. 1", "13", 0⟩, ⟨"§ 9, stk. 1", "17", 0⟩, ⟨"§ 10", "9", 1⟩, ⟨"§ 11", "10", 0⟩, ⟨"§ 12, stk. 1", "7", 0⟩, ⟨"§ 13, stk. 3", "13", 1⟩, ⟨"§ 13, stk. 3", "13", 2⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 18", "9", 1⟩, ⟨"§ 19", "9", 1⟩, ⟨"§ 20", "17", 1⟩, ⟨"§ 20", "17", 0⟩, ⟨"§ 21, stk. 1", "6", 0⟩, ⟨"§ 21, stk. 1", "12", 2⟩, ⟨"§ 21, stk. 1", "12", 3⟩, ⟨"§ 21, stk. 1", "15", 0⟩, ⟨"§ 21, stk. 1", "16", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210179705
