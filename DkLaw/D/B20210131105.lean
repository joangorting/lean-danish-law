import DkLaw.Basic

namespace DkLaw.D.B20210131105
open DkLaw

def law : Law :=
  ⟨"B20210131105", "/eli/lta/2021/1311", "BEKH",
   "Bekendtgørelse om fiskeri og fredningsbælter i Nissum Fjord", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 4, []⟩ .leaf) "15" ⟨"active", 4, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 6, []⟩ .leaf)) "5" ⟨"active", 6, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 5, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "12", 0⟩, ⟨"§ 4, stk. 3", "15", 1⟩, ⟨"§ 4, stk. 4", "4", 3⟩, ⟨"§ 4, stk. 5", "4", 1⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 5", "5", 4⟩, ⟨"§ 6, stk. 2", "11", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 9, stk. 5", "6", 0⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 11, stk. 3", "4", 0⟩, ⟨"§ 11, stk. 3", "11", 1⟩, ⟨"§ 11, stk. 4", "11", 1⟩, ⟨"§ 12, stk. 2", "2", 0⟩, ⟨"§ 12, stk. 2", "3", 0⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 17", "10", 0⟩, ⟨"§ 17", "15", 0⟩, ⟨"§ 18, stk. 1", "2", 0⟩, ⟨"§ 18, stk. 1", "3", 0⟩, ⟨"§ 18, stk. 1", "4", 1⟩, ⟨"§ 18, stk. 1", "4", 2⟩, ⟨"§ 18, stk. 1", "4", 3⟩, ⟨"§ 18, stk. 1", "4", 5⟩, ⟨"§ 18, stk. 1", "5", 0⟩, ⟨"§ 18, stk. 1", "8", 0⟩, ⟨"§ 18, stk. 1", "9", 1⟩, ⟨"§ 18, stk. 1", "9", 3⟩, ⟨"§ 18, stk. 1", "9", 5⟩, ⟨"§ 18, stk. 1", "10", 2⟩, ⟨"§ 18, stk. 1", "11", 2⟩, ⟨"§ 18, stk. 1", "11", 3⟩, ⟨"§ 18, stk. 1", "11", 4⟩, ⟨"§ 18, stk. 1", "12", 0⟩, ⟨"§ 18, stk. 1", "16", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210131105
