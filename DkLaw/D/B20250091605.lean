import DkLaw.Basic

namespace DkLaw.D.B20250091605
open DkLaw

def law : Law :=
  ⟨"B20250091605", "/eli/lta/2025/916", "BEKH",
   "Bekendtgørelse om forsøg med og test af selvkørende enheder", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 4, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "16" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 3, []⟩ (.node .leaf "19" ⟨"active", 1, []⟩ .leaf)) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 2, []⟩ .leaf))) "22" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "23" ⟨"active", 2, []⟩ .leaf) "24" ⟨"active", 1, []⟩ (.node .leaf "25" ⟨"active", 4, []⟩ .leaf)) "26" ⟨"active", 1, []⟩ (.node (.node .leaf "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 1, []⟩ (.node .leaf "29" ⟨"active", 2, []⟩ .leaf))) "3" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "20", 0⟩, ⟨"§ 3, stk. 1", "21", 0⟩, ⟨"§ 3, stk. 1", "4", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 2", "3", 3⟩, ⟨"§ 4, stk. 2", "7", 2⟩, ⟨"§ 4, stk. 2", "8", 0⟩, ⟨"§ 4, stk. 2", "10", 0⟩, ⟨"§ 4, stk. 2", "12", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 6", "8", 0⟩, ⟨"§ 6", "17", 0⟩, ⟨"§ 6", "25", 4⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 9, stk. 4", "9", 1⟩, ⟨"§ 12, stk. 1", "3", 3⟩, ⟨"§ 18, stk. 3", "18", 1⟩, ⟨"§ 19", "16", 0⟩, ⟨"§ 20, stk. 1", "5", 0⟩, ⟨"§ 20, stk. 1", "7", 1⟩, ⟨"§ 20, stk. 1", "9", 0⟩, ⟨"§ 20, stk. 1", "12", 0⟩, ⟨"§ 20, stk. 1", "14", 0⟩, ⟨"§ 20, stk. 1", "8", 2⟩, ⟨"§ 21, stk. 1", "5", 0⟩, ⟨"§ 21, stk. 1", "7", 1⟩, ⟨"§ 21, stk. 1", "9", 0⟩, ⟨"§ 21, stk. 1", "12", 0⟩, ⟨"§ 21, stk. 1", "14", 0⟩, ⟨"§ 21, stk. 1", "8", 2⟩, ⟨"§ 27", "7", 1⟩, ⟨"§ 27", "8", 0⟩, ⟨"§ 27", "16", 0⟩, ⟨"§ 27", "18", 0⟩, ⟨"§ 27", "19", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 20, stk. 1", "§ 8, stk. 2", "stk_out_of_range"⟩, ⟨"§ 21, stk. 1", "§ 8, stk. 2", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250091605
