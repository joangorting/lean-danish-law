import DkLaw.Basic

namespace DkLaw.D.B20240076005
open DkLaw

def law : Law :=
  ⟨"B20240076005", "/eli/lta/2024/760", "BEKH",
   "Bekendtgørelse om investorbeskyttelse ved værdipapirhandel", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 5, []⟩ (.node (.node .leaf "12" ⟨"active", 5, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 2, []⟩ .leaf))) "19" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 6, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 7, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "3", 0⟩, ⟨"§ 1, stk. 2", "5", 0⟩, ⟨"§ 1, stk. 2", "6", 0⟩, ⟨"§ 1, stk. 2", "8", 0⟩, ⟨"§ 1, stk. 2", "9", 0⟩, ⟨"§ 1, stk. 2", "10", 0⟩, ⟨"§ 1, stk. 2", "15", 0⟩, ⟨"§ 1, stk. 2", "17", 0⟩, ⟨"§ 1, stk. 3", "3", 0⟩, ⟨"§ 1, stk. 3", "4", 1⟩, ⟨"§ 1, stk. 3", "5", 1⟩, ⟨"§ 1, stk. 3", "6", 4⟩, ⟨"§ 1, stk. 3", "8", 5⟩, ⟨"§ 1, stk. 4", "4", 0⟩, ⟨"§ 1, stk. 4", "6", 0⟩, ⟨"§ 1, stk. 4", "8", 0⟩, ⟨"§ 1, stk. 4", "9", 0⟩, ⟨"§ 1, stk. 4", "13", 0⟩, ⟨"§ 2", "2", 7⟩, ⟨"§ 2", "2", 8⟩, ⟨"§ 4, stk. 2", "4", 3⟩, ⟨"§ 4, stk. 4", "4", 3⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 8, stk. 4", "8", 1⟩, ⟨"§ 8, stk. 7", "8", 1⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 11, stk. 1", "9", 0⟩, ⟨"§ 11, stk. 1", "10", 0⟩, ⟨"§ 11, stk. 1", "16", 0⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 11, stk. 4", "11", 2⟩, ⟨"§ 11, stk. 4", "11", 3⟩, ⟨"§ 12, stk. 1", "13", 0⟩, ⟨"§ 12, stk. 2", "7", 0⟩, ⟨"§ 12, stk. 4", "12", 1⟩, ⟨"§ 13", "12", 0⟩, ⟨"§ 19, stk. 1", "18", 2⟩, ⟨"§ 19, stk. 2", "5", 0⟩, ⟨"§ 19, stk. 2", "6", 2⟩, ⟨"§ 19, stk. 2", "6", 3⟩, ⟨"§ 19, stk. 2", "6", 4⟩, ⟨"§ 19, stk. 2", "7", 0⟩, ⟨"§ 19, stk. 3", "9", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2", "§ 2, stk. 7", "stk_out_of_range"⟩, ⟨"§ 2", "§ 2, stk. 8", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240076005
