import DkLaw.Basic

namespace DkLaw.D.B20190052705
open DkLaw

def law : Law :=
  ⟨"B20190052705", "/eli/lta/2019/527", "BEKH",
   "Bekendtgørelse om gymnasial supplering", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 5, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "15" ⟨"active", 3, []⟩ .leaf))) "16" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 3, []⟩ (.node .leaf "19" ⟨"active", 4, []⟩ .leaf)) "2" ⟨"active", 2, []⟩ (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 3, []⟩ .leaf))) "22" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "23" ⟨"active", 4, []⟩ .leaf) "24" ⟨"active", 2, []⟩ (.node .leaf "25" ⟨"active", 1, []⟩ .leaf)) "26" ⟨"active", 3, []⟩ (.node (.node .leaf "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 1, []⟩ (.node .leaf "29" ⟨"active", 3, []⟩ .leaf))) "3" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 3, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 4, []⟩ .leaf)) "7" ⟨"active", 5, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "21", 0⟩, ⟨"§ 2, stk. 1", "23", 2⟩, ⟨"§ 3, stk. 4", "2", 2⟩, ⟨"§ 4, stk. 1", "1", 0⟩, ⟨"§ 4, stk. 1", "5", 0⟩, ⟨"§ 4, stk. 2", "1", 0⟩, ⟨"§ 4, stk. 2", "19", 0⟩, ⟨"§ 4, stk. 3", "1", 0⟩, ⟨"§ 5", "4", 2⟩, ⟨"§ 5", "4", 1⟩, ⟨"§ 5", "19", 0⟩, ⟨"§ 6, stk. 1", "3", 2⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 6, stk. 4", "10", 0⟩, ⟨"§ 6, stk. 4", "15", 3⟩, ⟨"§ 7, stk. 1", "3", 4⟩, ⟨"§ 7, stk. 1", "19", 0⟩, ⟨"§ 7, stk. 3", "2", 2⟩, ⟨"§ 7, stk. 5", "3", 4⟩, ⟨"§ 8", "3", 2⟩, ⟨"§ 14, stk. 1", "15", 3⟩, ⟨"§ 15, stk. 1", "11", 1⟩, ⟨"§ 15, stk. 1", "29", 3⟩, ⟨"§ 19, stk. 1", "4", 2⟩, ⟨"§ 19, stk. 1", "2", 2⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 23, stk. 1", "2", 2⟩, ⟨"§ 23, stk. 2", "23", 1⟩, ⟨"§ 23, stk. 3", "4", 1⟩, ⟨"§ 23, stk. 3", "4", 3⟩, ⟨"§ 23, stk. 3", "5", 0⟩, ⟨"§ 23, stk. 3", "9", 2⟩, ⟨"§ 23, stk. 3", "13", 0⟩, ⟨"§ 23, stk. 3", "16", 0⟩, ⟨"§ 23, stk. 4", "3", 4⟩, ⟨"§ 23, stk. 4", "23", 3⟩, ⟨"§ 24, stk. 2", "24", 1⟩, ⟨"§ 26, stk. 1", "23", 3⟩, ⟨"§ 26, stk. 1", "27", 0⟩, ⟨"§ 26, stk. 3", "23", 4⟩, ⟨"§ 29, stk. 3", "15", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190052705
