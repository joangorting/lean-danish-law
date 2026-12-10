import DkLaw.Basic

namespace DkLaw.D.B20230087005
open DkLaw

def law : Law :=
  ⟨"B20230087005", "/eli/lta/2023/870", "BEKH",
   "Bekendtgørelse om fartøjer, der anvendes til erhvervsmæssigt fiskeri i saltvand", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 5, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 5, []⟩ (.node .leaf "15" ⟨"active", 3, []⟩ .leaf))) "16" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node .leaf "19" ⟨"active", 3, []⟩ .leaf)) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "20" ⟨"active", 5, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node .leaf "22" ⟨"active", 1, []⟩ .leaf)))) "23" ⟨"active", 6, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 1, []⟩ .leaf) "25" ⟨"active", 1, []⟩ (.node .leaf "26" ⟨"active", 1, []⟩ .leaf)) "27" ⟨"active", 1, []⟩ (.node (.node .leaf "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 5, []⟩ .leaf))) "30" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "31" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "3", 1⟩, ⟨"§ 2", "11", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 4", "3", 1⟩, ⟨"§ 3, stk. 5", "3", 4⟩, ⟨"§ 4, stk. 1", "3", 1⟩, ⟨"§ 4, stk. 1", "3", 2⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 8", "3", 1⟩, ⟨"§ 9", "3", 1⟩, ⟨"§ 11, stk. 1", "3", 1⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 11, stk. 4", "11", 1⟩, ⟨"§ 11, stk. 5", "3", 1⟩, ⟨"§ 11, stk. 5", "11", 1⟩, ⟨"§ 12", "11", 0⟩, ⟨"§ 12", "3", 1⟩, ⟨"§ 13, stk. 1", "3", 1⟩, ⟨"§ 13, stk. 2", "1", 0⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 14, stk. 4", "14", 1⟩, ⟨"§ 14, stk. 5", "3", 1⟩, ⟨"§ 14, stk. 5", "14", 1⟩, ⟨"§ 15, stk. 1", "3", 1⟩, ⟨"§ 19, stk. 1", "3", 1⟩, ⟨"§ 19, stk. 1", "31", 0⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 19, stk. 3", "3", 1⟩, ⟨"§ 19, stk. 3", "17", 0⟩, ⟨"§ 20, stk. 1", "19", 1⟩, ⟨"§ 20, stk. 4", "20", 3⟩, ⟨"§ 20, stk. 5", "20", 3⟩, ⟨"§ 21", "22", 0⟩, ⟨"§ 23, stk. 1", "23", 2⟩, ⟨"§ 23, stk. 2", "23", 1⟩, ⟨"§ 23, stk. 6", "23", 5⟩, ⟨"§ 24", "23", 0⟩, ⟨"§ 25", "3", 1⟩, ⟨"§ 28", "27", 0⟩, ⟨"§ 29, stk. 1", "1", 1⟩, ⟨"§ 29, stk. 1", "4", 1⟩, ⟨"§ 29, stk. 1", "4", 2⟩, ⟨"§ 29, stk. 1", "5", 0⟩, ⟨"§ 29, stk. 1", "7", 0⟩, ⟨"§ 29, stk. 1", "11", 3⟩, ⟨"§ 29, stk. 1", "15", 0⟩, ⟨"§ 29, stk. 1", "18", 0⟩, ⟨"§ 31, stk. 1", "19", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230087005
