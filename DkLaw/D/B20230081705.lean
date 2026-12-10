import DkLaw.Basic

namespace DkLaw.D.B20230081705
open DkLaw

def law : Law :=
  ⟨"B20230081705", "/eli/lta/2023/817", "BEKH",
   "Bekendtgørelse om aflivning, herunder slagtning, af dyr", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 6, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 4, []⟩ (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "17" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node .leaf "20" ⟨"active", 2, []⟩ .leaf)) "21" ⟨"active", 2, []⟩ (.node (.node .leaf "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 4, []⟩ (.node .leaf "24" ⟨"active", 1, []⟩ .leaf)))) "25" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "26" ⟨"active", 2, []⟩ .leaf) "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 1, []⟩ (.node .leaf "29" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "30" ⟨"active", 1, []⟩ .leaf) "31" ⟨"active", 1, []⟩ (.node .leaf "32" ⟨"active", 1, []⟩ .leaf))) "33" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "34" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 5", "10", 0⟩, ⟨"§ 1, stk. 6", "33", 1⟩, ⟨"§ 1, stk. 6", "1", 4⟩, ⟨"§ 7", "6", 0⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 10, stk. 1", "8", 0⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 11, stk. 1", "12", 0⟩, ⟨"§ 11, stk. 1", "13", 0⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 21, stk. 2", "21", 1⟩, ⟨"§ 23, stk. 1", "17", 0⟩, ⟨"§ 23, stk. 3", "23", 1⟩, ⟨"§ 23, stk. 3", "23", 2⟩, ⟨"§ 25", "26", 0⟩, ⟨"§ 25", "22", 0⟩, ⟨"§ 26, stk. 1", "26", 2⟩, ⟨"§ 27", "25", 0⟩, ⟨"§ 33, stk. 1", "5", 0⟩, ⟨"§ 33, stk. 1", "6", 0⟩, ⟨"§ 33, stk. 1", "8", 0⟩, ⟨"§ 33, stk. 1", "9", 2⟩, ⟨"§ 33, stk. 1", "11", 0⟩, ⟨"§ 33, stk. 1", "12", 0⟩, ⟨"§ 33, stk. 1", "13", 1⟩, ⟨"§ 33, stk. 1", "13", 2⟩, ⟨"§ 33, stk. 1", "14", 0⟩, ⟨"§ 33, stk. 1", "20", 0⟩, ⟨"§ 33, stk. 1", "21", 0⟩, ⟨"§ 33, stk. 1", "24", 0⟩, ⟨"§ 33, stk. 1", "25", 0⟩, ⟨"§ 33, stk. 1", "27", 0⟩, ⟨"§ 33, stk. 1", "28", 0⟩, ⟨"§ 33, stk. 1", "30", 0⟩, ⟨"§ 33, stk. 2", "33", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230081705
