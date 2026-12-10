import DkLaw.Basic

namespace DkLaw.D.B20220109905
open DkLaw

def law : Law :=
  ⟨"B20220109905", "/eli/lta/2022/1099", "BEKH",
   "Bekendtgørelse om ioniserende stråling og arbejdsmiljø i Grønland", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 5, []⟩ (.node .leaf "15" ⟨"active", 3, []⟩ .leaf))) "16" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node .leaf "19" ⟨"active", 1, []⟩ .leaf)) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 3, []⟩ .leaf))) "22" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "24" ⟨"active", 1, []⟩ (.node .leaf "25" ⟨"active", 1, []⟩ .leaf)) "26" ⟨"active", 1, []⟩ (.node (.node .leaf "27" ⟨"active", 3, []⟩ .leaf) "28" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 4, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 4", "7", 0⟩, ⟨"§ 1, stk. 4", "11", 0⟩, ⟨"§ 1, stk. 4", "19", 0⟩, ⟨"§ 1, stk. 4", "20", 0⟩, ⟨"§ 1, stk. 4", "24", 0⟩, ⟨"§ 1, stk. 5", "1", 1⟩, ⟨"§ 7, stk. 2", "8", 0⟩, ⟨"§ 11", "7", 0⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 15, stk. 1", "8", 0⟩, ⟨"§ 17, stk. 1", "14", 1⟩, ⟨"§ 17, stk. 2", "14", 2⟩, ⟨"§ 22", "21", 0⟩, ⟨"§ 27, stk. 2", "5", 0⟩, ⟨"§ 27, stk. 2", "8", 0⟩, ⟨"§ 27, stk. 2", "9", 1⟩, ⟨"§ 27, stk. 2", "10", 0⟩, ⟨"§ 27, stk. 2", "16", 0⟩, ⟨"§ 27, stk. 2", "20", 0⟩, ⟨"§ 27, stk. 2", "24", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220109905
