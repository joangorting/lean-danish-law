import DkLaw.Basic

namespace DkLaw.D.B20200172105
open DkLaw

def law : Law :=
  ⟨"B20200172105", "/eli/lta/2020/1721", "BEKH",
   "Bekendtgørelse om Fødevarestyrelsens opgaver og beføjelser", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 5, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 5, []⟩ .leaf) "21" ⟨"active", 5, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "23" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 7", "9", 0⟩, ⟨"§ 7", "10", 0⟩, ⟨"§ 8", "24", 0⟩, ⟨"§ 8", "9", 0⟩, ⟨"§ 9", "7", 0⟩, ⟨"§ 9", "8", 0⟩, ⟨"§ 10, stk. 1", "7", 0⟩, ⟨"§ 10, stk. 1", "66 a", 0⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 10, stk. 5", "10", 4⟩, ⟨"§ 11", "10", 1⟩, ⟨"§ 11", "10", 2⟩, ⟨"§ 11", "10", 3⟩, ⟨"§ 11", "10", 4⟩, ⟨"§ 11", "11", 2⟩, ⟨"§ 12", "13", 1⟩, ⟨"§ 12", "13", 3⟩, ⟨"§ 12", "15", 2⟩, ⟨"§ 12", "15", 3⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 15", "18", 0⟩, ⟨"§ 19, stk. 1", "7", 0⟩, ⟨"§ 19, stk. 1", "8", 0⟩, ⟨"§ 19, stk. 1", "10", 0⟩, ⟨"§ 19, stk. 1", "18", 0⟩, ⟨"§ 20, stk. 1", "7", 0⟩, ⟨"§ 20, stk. 1", "10", 0⟩, ⟨"§ 20, stk. 1", "16", 0⟩, ⟨"§ 20, stk. 1", "4", 1⟩, ⟨"§ 20, stk. 4", "7", 0⟩, ⟨"§ 20, stk. 5", "8", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 8", "§ 24", "missing_para"⟩, ⟨"§ 10, stk. 1", "§ 66 a", "missing_para"⟩, ⟨"§ 11", "§ 11, stk. 2", "stk_out_of_range"⟩, ⟨"§ 12", "§ 13, stk. 3", "stk_out_of_range"⟩, ⟨"§ 12", "§ 15, stk. 2", "stk_out_of_range"⟩, ⟨"§ 12", "§ 15, stk. 3", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200172105
