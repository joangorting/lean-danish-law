import DkLaw.Basic

namespace DkLaw.D.B19900019005
open DkLaw

def law : Law :=
  ⟨"B19900019005", "/eli/lta/1990/190", "BEKH",
   "Bekendtgørelse om administration af ældreboliger", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 5, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 6, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 3, []⟩ (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 4, []⟩ .leaf))) "20" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 4, []⟩ .leaf) "22" ⟨"active", 2, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node (.node .leaf "24" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 5, []⟩ .leaf) "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 8, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "2", 0⟩, ⟨"§ 1, stk. 2", "6", 0⟩, ⟨"§ 1, stk. 2", "18", 0⟩, ⟨"§ 1, stk. 2", "21", 0⟩, ⟨"§ 1, stk. 2", "23", 0⟩, ⟨"§ 1, stk. 2", "24", 0⟩, ⟨"§ 4, stk. 3", "5", 1⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 6, stk. 1", "1", 4⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 3", "1", 4⟩, ⟨"§ 6, stk. 4", "11", 1⟩, ⟨"§ 6, stk. 4", "11", 2⟩, ⟨"§ 6, stk. 4", "11", 3⟩, ⟨"§ 6, stk. 4", "11", 4⟩, ⟨"§ 7", "1", 3⟩, ⟨"§ 10, stk. 1", "14", 0⟩, ⟨"§ 13, stk. 1", "11", 1⟩, ⟨"§ 13, stk. 1", "11", 2⟩, ⟨"§ 13, stk. 2", "11", 1⟩, ⟨"§ 14, stk. 1", "8", 3⟩, ⟨"§ 14, stk. 5", "14", 1⟩, ⟨"§ 14, stk. 5", "14", 2⟩, ⟨"§ 14, stk. 5", "14", 3⟩, ⟨"§ 14, stk. 5", "14", 4⟩, ⟨"§ 14, stk. 6", "10", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 6, stk. 1", "§ 1, stk. 4", "stk_out_of_range"⟩, ⟨"§ 6, stk. 3", "§ 1, stk. 4", "stk_out_of_range"⟩, ⟨"§ 7", "§ 1, stk. 3", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19900019005
