import DkLaw.Basic

namespace DkLaw.D.B20230008105
open DkLaw

def law : Law :=
  ⟨"B20230008105", "/eli/lta/2023/81", "BEKH",
   "Bekendtgørelse om økologisk arealstøtte for 2023", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 5, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 6, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 3, []⟩ .leaf)) "19" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf))) "21" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node .leaf "24" ⟨"active", 2, []⟩ .leaf)) "25" ⟨"active", 2, []⟩ (.node (.node .leaf "26" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "4", 1⟩, ⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 6", "25", 3⟩, ⟨"§ 6", "26", 4⟩, ⟨"§ 6", "27", 5⟩, ⟨"§ 6", "39", 1⟩, ⟨"§ 7", "6", 0⟩, ⟨"§ 11", "5", 0⟩, ⟨"§ 11", "6", 0⟩, ⟨"§ 11", "7", 0⟩, ⟨"§ 12", "8", 0⟩, ⟨"§ 13, stk. 1", "13", 2⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 13, stk. 3", "13", 1⟩, ⟨"§ 14", "5", 0⟩, ⟨"§ 14", "6", 0⟩, ⟨"§ 14", "7", 0⟩, ⟨"§ 14", "15", 2⟩, ⟨"§ 15, stk. 1", "8", 0⟩, ⟨"§ 15, stk. 3", "15", 2⟩, ⟨"§ 15, stk. 4", "15", 2⟩, ⟨"§ 16", "5", 0⟩, ⟨"§ 16", "6", 0⟩, ⟨"§ 16", "7", 0⟩, ⟨"§ 17", "8", 0⟩, ⟨"§ 21, stk. 1", "5", 0⟩, ⟨"§ 21, stk. 1", "7", 0⟩, ⟨"§ 21, stk. 1", "10", 0⟩, ⟨"§ 21, stk. 1", "11", 0⟩, ⟨"§ 21, stk. 1", "14", 0⟩, ⟨"§ 21, stk. 1", "16", 0⟩, ⟨"§ 21, stk. 2", "8", 0⟩, ⟨"§ 21, stk. 2", "9", 0⟩, ⟨"§ 21, stk. 2", "12", 0⟩, ⟨"§ 21, stk. 2", "13", 0⟩, ⟨"§ 21, stk. 2", "15", 0⟩, ⟨"§ 21, stk. 2", "17", 0⟩, ⟨"§ 24, stk. 1", "25", 1⟩, ⟨"§ 24, stk. 2", "25", 2⟩, ⟨"§ 25, stk. 2", "25", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 6", "§ 25, stk. 3", "stk_out_of_range"⟩, ⟨"§ 6", "§ 26, stk. 4", "stk_out_of_range"⟩, ⟨"§ 6", "§ 27", "missing_para"⟩, ⟨"§ 6", "§ 39", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230008105
