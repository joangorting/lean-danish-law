import DkLaw.Basic

namespace DkLaw.D.B20260084605
open DkLaw

def law : Law :=
  ⟨"B20260084605", "/eli/lta/2026/846", "BEKH",
   "Bekendtgørelse om Grøn Investeringsordning", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 5, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 5, []⟩ .leaf) "14" ⟨"active", 3, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf))) "3" ⟨"active", 8, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 5, []⟩ .leaf) "5" ⟨"active", 5, []⟩ (.node .leaf "6" ⟨"active", 4, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 7, []⟩ .leaf) "9" ⟨"active", 6, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "3", 0⟩, ⟨"§ 1, stk. 2", "4", 0⟩, ⟨"§ 1, stk. 2", "6", 0⟩, ⟨"§ 3, stk. 6", "4", 0⟩, ⟨"§ 3, stk. 6", "5", 0⟩, ⟨"§ 3, stk. 6", "6", 0⟩, ⟨"§ 3, stk. 7", "3", 1⟩, ⟨"§ 4, stk. 2", "4", 3⟩, ⟨"§ 4, stk. 3", "3", 3⟩, ⟨"§ 4, stk. 3", "3", 4⟩, ⟨"§ 4, stk. 3", "3", 1⟩, ⟨"§ 4, stk. 3", "3", 2⟩, ⟨"§ 5, stk. 1", "4", 1⟩, ⟨"§ 5, stk. 1", "3", 2⟩, ⟨"§ 5, stk. 1", "3", 0⟩, ⟨"§ 5, stk. 1", "6", 5⟩, ⟨"§ 5, stk. 1", "4", 5⟩, ⟨"§ 5, stk. 1", "5", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 5", "5", 3⟩, ⟨"§ 5, stk. 5", "5", 4⟩, ⟨"§ 6, stk. 1", "1", 2⟩, ⟨"§ 7, stk. 2", "5", 1⟩, ⟨"§ 8, stk. 1", "4", 0⟩, ⟨"§ 8, stk. 1", "5", 0⟩, ⟨"§ 8, stk. 1", "6", 0⟩, ⟨"§ 8, stk. 2", "5", 1⟩, ⟨"§ 8, stk. 4", "8", 2⟩, ⟨"§ 8, stk. 7", "5", 0⟩, ⟨"§ 8, stk. 7", "6", 0⟩, ⟨"§ 9, stk. 2", "5", 3⟩, ⟨"§ 9, stk. 5", "5", 3⟩, ⟨"§ 10", "8", 1⟩, ⟨"§ 10", "9", 1⟩, ⟨"§ 10", "9", 4⟩, ⟨"§ 10", "9", 5⟩, ⟨"§ 14, stk. 3", "3", 5⟩, ⟨"§ 14, stk. 3", "5", 5⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 5, stk. 1", "§ 6, stk. 5", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260084605
