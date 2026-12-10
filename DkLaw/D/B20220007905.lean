import DkLaw.Basic

namespace DkLaw.D.B20220007905
open DkLaw

def law : Law :=
  ⟨"B20220007905", "/eli/lta/2022/79", "BEKH",
   "Bekendtgørelse om bispevalg", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 4, []⟩ .leaf)) "14" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 3, []⟩ (.node (.node .leaf "18" ⟨"active", 3, []⟩ .leaf) "19" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 7, stk. 1", "5", 1⟩, ⟨"§ 8, stk. 1", "6", 2⟩, ⟨"§ 9", "7", 0⟩, ⟨"§ 10", "7", 0⟩, ⟨"§ 11", "9", 0⟩, ⟨"§ 11", "10", 0⟩, ⟨"§ 12, stk. 1", "7", 0⟩, ⟨"§ 12, stk. 1", "10", 0⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 13, stk. 4", "13", 3⟩, ⟨"§ 14, stk. 1", "13", 3⟩, ⟨"§ 15, stk. 1", "7", 0⟩, ⟨"§ 15, stk. 1", "9", 0⟩, ⟨"§ 15, stk. 1", "10", 0⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 16, stk. 1", "15", 0⟩, ⟨"§ 16, stk. 2", "15", 0⟩, ⟨"§ 17, stk. 3", "7", 0⟩, ⟨"§ 17, stk. 3", "9", 0⟩, ⟨"§ 17, stk. 3", "10", 0⟩, ⟨"§ 18, stk. 3", "18", 1⟩, ⟨"§ 18, stk. 3", "18", 2⟩, ⟨"§ 19, stk. 1", "15", 0⟩, ⟨"§ 19, stk. 2", "13", 2⟩, ⟨"§ 19, stk. 2", "16", 0⟩, ⟨"§ 19, stk. 2", "17", 2⟩, ⟨"§ 19, stk. 2", "17", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220007905
