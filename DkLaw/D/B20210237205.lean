import DkLaw.Basic

namespace DkLaw.D.B20210237205
open DkLaw

def law : Law :=
  ⟨"B20210237205", "/eli/lta/2021/2372", "BEKH",
   "Bekendtgørelse om Skatteankestyrelsen", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 4, []⟩ .leaf) "14" ⟨"active", 3, []⟩ .leaf)) "15" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 7, []⟩ (.node (.node .leaf "19" ⟨"active", 6, []⟩ .leaf) "2" ⟨"active", 10, []⟩ .leaf))) "20" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 2, []⟩ (.node (.node .leaf "24" ⟨"active", 6, []⟩ .leaf) "3" ⟨"active", 6, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 4, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 4", "23", 0⟩, ⟨"§ 2, stk. 4", "2", 1⟩, ⟨"§ 2, stk. 4", "2", 2⟩, ⟨"§ 2, stk. 5", "2", 1⟩, ⟨"§ 2, stk. 5", "2", 2⟩, ⟨"§ 2, stk. 6", "2", 1⟩, ⟨"§ 2, stk. 6", "2", 2⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "2", 1⟩, ⟨"§ 3, stk. 4", "3", 1⟩, ⟨"§ 3, stk. 5", "3", 1⟩, ⟨"§ 3, stk. 5", "3", 3⟩, ⟨"§ 9, stk. 3", "9", 2⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 13, stk. 3", "13", 1⟩, ⟨"§ 13, stk. 4", "13", 1⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 14, stk. 3", "13", 4⟩, ⟨"§ 14, stk. 3", "14", 1⟩, ⟨"§ 19, stk. 4", "19", 3⟩, ⟨"§ 19, stk. 5", "19", 3⟩, ⟨"§ 21, stk. 2", "20", 1⟩, ⟨"§ 21, stk. 2", "20", 2⟩, ⟨"§ 21, stk. 2", "20", 3⟩, ⟨"§ 23, stk. 1", "1", 4⟩, ⟨"§ 24, stk. 4", "2", 8⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210237205
