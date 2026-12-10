import DkLaw.Basic

namespace DkLaw.D.B20230080905
open DkLaw

def law : Law :=
  ⟨"B20230080905", "/eli/lta/2023/809", "BEKH",
   "Bekendtgørelse om infrastrukturforvalteres uafhængighed og uvildighed", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "16" ⟨"active", 6, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node .leaf "19" ⟨"active", 2, []⟩ .leaf)) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "20" ⟨"active", 3, []⟩ .leaf) "21" ⟨"active", 2, []⟩ .leaf))) "22" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "23" ⟨"active", 3, []⟩ .leaf) "24" ⟨"active", 1, []⟩ (.node .leaf "25" ⟨"active", 1, []⟩ .leaf)) "26" ⟨"active", 1, []⟩ (.node (.node .leaf "27" ⟨"active", 2, []⟩ .leaf) "28" ⟨"active", 2, []⟩ .leaf)) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 10", "3", 0⟩, ⟨"§ 10", "5", 0⟩, ⟨"§ 16, stk. 4", "16", 1⟩, ⟨"§ 16, stk. 4", "16", 3⟩, ⟨"§ 16, stk. 6", "3", 0⟩, ⟨"§ 16, stk. 6", "9", 0⟩, ⟨"§ 16, stk. 6", "11", 0⟩, ⟨"§ 16, stk. 6", "15", 0⟩, ⟨"§ 16, stk. 6", "20", 0⟩, ⟨"§ 16, stk. 6", "25", 0⟩, ⟨"§ 17", "15", 0⟩, ⟨"§ 17", "6", 0⟩, ⟨"§ 17", "9", 0⟩, ⟨"§ 17", "11", 0⟩, ⟨"§ 17", "20", 0⟩, ⟨"§ 17", "25", 0⟩, ⟨"§ 23, stk. 2", "23", 1⟩, ⟨"§ 26", "3", 0⟩, ⟨"§ 26", "25", 0⟩, ⟨"§ 27, stk. 1", "4", 0⟩, ⟨"§ 27, stk. 1", "9", 0⟩, ⟨"§ 27, stk. 1", "12", 1⟩, ⟨"§ 27, stk. 1", "15", 0⟩, ⟨"§ 27, stk. 1", "16", 2⟩, ⟨"§ 27, stk. 1", "16", 4⟩, ⟨"§ 27, stk. 1", "20", 0⟩, ⟨"§ 27, stk. 1", "21", 1⟩, ⟨"§ 27, stk. 1", "22", 0⟩, ⟨"§ 27, stk. 1", "23", 1⟩, ⟨"§ 27, stk. 1", "23", 2⟩, ⟨"§ 27, stk. 1", "24", 0⟩, ⟨"§ 27, stk. 1", "25", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230080905
