import DkLaw.Basic

namespace DkLaw.D.B20240152705
open DkLaw

def law : Law :=
  ⟨"B20240152705", "/eli/lta/2024/1527", "BEKH",
   "Bekendtgørelse om fastsættelse af variabelt vandafledningsbidrag, og om pristalskorrektion af tilslutningsbidrag og fast vandafledningsbidrag", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 5, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 3, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 3", "10", 0⟩, ⟨"§ 3", "11", 0⟩, ⟨"§ 3", "2", 1⟩, ⟨"§ 3", "5", 0⟩, ⟨"§ 3", "6", 0⟩, ⟨"§ 4", "10", 0⟩, ⟨"§ 4", "11", 0⟩, ⟨"§ 4", "5", 0⟩, ⟨"§ 4", "6", 0⟩, ⟨"§ 4", "2", 1⟩, ⟨"§ 5, stk. 1", "14", 1⟩, ⟨"§ 5, stk. 1", "14", 2⟩, ⟨"§ 5, stk. 1", "10", 0⟩, ⟨"§ 5, stk. 1", "11", 0⟩, ⟨"§ 5, stk. 1", "2", 1⟩, ⟨"§ 5, stk. 2", "2", 2⟩, ⟨"§ 5, stk. 2", "14", 1⟩, ⟨"§ 5, stk. 2", "14", 2⟩, ⟨"§ 6", "3", 0⟩, ⟨"§ 6", "4", 0⟩, ⟨"§ 6", "5", 0⟩, ⟨"§ 6", "7", 0⟩, ⟨"§ 7", "3", 0⟩, ⟨"§ 7", "6", 0⟩, ⟨"§ 7", "2", 1⟩, ⟨"§ 8", "10", 0⟩, ⟨"§ 8", "11", 0⟩, ⟨"§ 8", "3", 0⟩, ⟨"§ 8", "7", 0⟩, ⟨"§ 9", "2", 1⟩, ⟨"§ 10, stk. 1", "3", 0⟩, ⟨"§ 10, stk. 1", "6", 0⟩, ⟨"§ 10, stk. 2", "3", 0⟩, ⟨"§ 10, stk. 2", "6", 0⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 10, stk. 3", "10", 2⟩, ⟨"§ 10, stk. 4", "3", 0⟩, ⟨"§ 10, stk. 4", "6", 0⟩, ⟨"§ 10, stk. 4", "10", 1⟩, ⟨"§ 10, stk. 4", "10", 2⟩, ⟨"§ 10, stk. 4", "10", 3⟩, ⟨"§ 10, stk. 5", "11", 0⟩, ⟨"§ 11, stk. 1", "10", 0⟩, ⟨"§ 11, stk. 1", "13", 0⟩, ⟨"§ 11, stk. 3", "3", 0⟩, ⟨"§ 11, stk. 3", "6", 0⟩, ⟨"§ 11, stk. 3", "10", 2⟩, ⟨"§ 12", "10", 1⟩, ⟨"§ 12", "11", 1⟩, ⟨"§ 13", "10", 1⟩, ⟨"§ 13", "11", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 5, stk. 1", "§ 14, stk. 2", "stk_out_of_range"⟩, ⟨"§ 5, stk. 2", "§ 14, stk. 2", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240152705
