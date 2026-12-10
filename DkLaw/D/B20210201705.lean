import DkLaw.Basic

namespace DkLaw.D.B20210201705
open DkLaw

def law : Law :=
  ⟨"B20210201705", "/eli/lta/2021/2017", "BEKH",
   "Bekendtgørelse om forvaltning af Digital Post fra offentlige afsendere", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 5, []⟩ .leaf) "16" ⟨"active", 10, []⟩ (.node .leaf "17" ⟨"active", 3, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 5, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 2", "4", 0⟩, ⟨"§ 6, stk. 1", "7", 0⟩, ⟨"§ 6, stk. 1", "11", 0⟩, ⟨"§ 6, stk. 2", "16", 0⟩, ⟨"§ 6, stk. 3", "17", 0⟩, ⟨"§ 8, stk. 1", "15", 3⟩, ⟨"§ 8, stk. 1", "15", 4⟩, ⟨"§ 8, stk. 2", "7", 0⟩, ⟨"§ 9, stk. 1", "8", 2⟩, ⟨"§ 9, stk. 3", "7", 2⟩, ⟨"§ 9, stk. 4", "9", 1⟩, ⟨"§ 9, stk. 5", "7", 0⟩, ⟨"§ 9, stk. 5", "9", 1⟩, ⟨"§ 10, stk. 1", "15", 3⟩, ⟨"§ 10, stk. 1", "15", 4⟩, ⟨"§ 10, stk. 2", "7", 0⟩, ⟨"§ 10, stk. 2", "11", 0⟩, ⟨"§ 12, stk. 1", "11", 0⟩, ⟨"§ 12, stk. 2", "15", 4⟩, ⟨"§ 12, stk. 2", "15", 5⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 14, stk. 3", "7", 0⟩, ⟨"§ 14, stk. 3", "11", 0⟩, ⟨"§ 14, stk. 3", "15", 4⟩, ⟨"§ 15, stk. 3", "7", 0⟩, ⟨"§ 15, stk. 3", "11", 0⟩, ⟨"§ 15, stk. 3", "15", 2⟩, ⟨"§ 16, stk. 1", "16", 9⟩, ⟨"§ 16, stk. 2", "16", 9⟩, ⟨"§ 16, stk. 3", "16", 1⟩, ⟨"§ 16, stk. 4", "16", 5⟩, ⟨"§ 16, stk. 5", "16", 1⟩, ⟨"§ 16, stk. 5", "16", 2⟩, ⟨"§ 16, stk. 6", "16", 1⟩, ⟨"§ 16, stk. 6", "16", 2⟩, ⟨"§ 16, stk. 9", "16", 1⟩, ⟨"§ 16, stk. 9", "16", 2⟩, ⟨"§ 17, stk. 2", "7", 0⟩, ⟨"§ 17, stk. 2", "11", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 9, stk. 3", "§ 7, stk. 2", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210201705
