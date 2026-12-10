import DkLaw.Basic

namespace DkLaw.D.B20240153605
open DkLaw

def law : Law :=
  ⟨"B20240153605", "/eli/lta/2024/1536", "BEKH",
   "Bekendtgørelse om rapporter om solvens og finansiel situation for gruppe 1-forsikringsselskaber m.v.", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 4, []⟩ (.node .leaf "6" ⟨"active", 4, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "3", 0⟩, ⟨"§ 2", "6", 0⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 7", "3", 0⟩, ⟨"§ 7", "4", 0⟩, ⟨"§ 7", "8", 0⟩, ⟨"§ 7", "10", 0⟩, ⟨"§ 8, stk. 3", "4", 3⟩, ⟨"§ 8, stk. 3", "4", 4⟩, ⟨"§ 9", "6", 0⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 10, stk. 4", "8", 0⟩, ⟨"§ 10, stk. 4", "9", 0⟩, ⟨"§ 12, stk. 1", "5", 3⟩, ⟨"§ 12, stk. 1", "6", 0⟩, ⟨"§ 12, stk. 1", "9", 0⟩, ⟨"§ 12, stk. 1", "11", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 8, stk. 3", "§ 4, stk. 3", "stk_out_of_range"⟩, ⟨"§ 8, stk. 3", "§ 4, stk. 4", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240153605
