import DkLaw.Basic

namespace DkLaw.D.B20170127305
open DkLaw

def law : Law :=
  ⟨"B20170127305", "/eli/lta/2017/1273", "BEKH",
   "Bekendtgørelse om Landbrugsstyrelsens opgaver og beføjelser", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 4, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf))) "19" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 4, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 5, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "5", 0⟩, ⟨"§ 3, stk. 1", "6", 0⟩, ⟨"§ 3, stk. 1", "8", 0⟩, ⟨"§ 3, stk. 1", "15", 0⟩, ⟨"§ 5, stk. 1", "7", 0⟩, ⟨"§ 5, stk. 1", "5", 2⟩, ⟨"§ 5, stk. 1", "5", 3⟩, ⟨"§ 5, stk. 1", "5", 4⟩, ⟨"§ 5, stk. 3", "24", 0⟩, ⟨"§ 6, stk. 1", "24", 0⟩, ⟨"§ 6, stk. 1", "7", 0⟩, ⟨"§ 6, stk. 2", "24", 0⟩, ⟨"§ 6, stk. 3", "24", 0⟩, ⟨"§ 7", "5", 0⟩, ⟨"§ 7", "6", 0⟩, ⟨"§ 10", "9", 0⟩, ⟨"§ 10", "17", 5⟩, ⟨"§ 10", "15", 2⟩, ⟨"§ 10", "10", 0⟩, ⟨"§ 10", "9", 5⟩, ⟨"§ 10", "14", 1⟩, ⟨"§ 10", "18", 1⟩, ⟨"§ 10", "25 f", 0⟩, ⟨"§ 10", "36", 2⟩, ⟨"§ 10", "2", 5⟩, ⟨"§ 10", "13", 2⟩, ⟨"§ 10", "14", 2⟩, ⟨"§ 12", "15", 1⟩, ⟨"§ 12", "17", 1⟩, ⟨"§ 12", "18", 0⟩, ⟨"§ 15, stk. 1", "5", 0⟩, ⟨"§ 15, stk. 1", "6", 0⟩, ⟨"§ 15, stk. 1", "8", 0⟩, ⟨"§ 15, stk. 1", "14", 0⟩, ⟨"§ 16, stk. 1", "24", 0⟩, ⟨"§ 16, stk. 2", "16", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 5, stk. 3", "§ 24", "missing_para"⟩, ⟨"§ 6, stk. 1", "§ 24", "missing_para"⟩, ⟨"§ 6, stk. 2", "§ 24", "missing_para"⟩, ⟨"§ 6, stk. 3", "§ 24", "missing_para"⟩, ⟨"§ 10", "§ 17, stk. 5", "stk_out_of_range"⟩, ⟨"§ 10", "§ 9, stk. 5", "stk_out_of_range"⟩, ⟨"§ 10", "§ 25 f", "missing_para"⟩, ⟨"§ 10", "§ 36", "missing_para"⟩, ⟨"§ 10", "§ 2, stk. 5", "stk_out_of_range"⟩, ⟨"§ 10", "§ 13, stk. 2", "stk_out_of_range"⟩, ⟨"§ 16, stk. 1", "§ 24", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20170127305
