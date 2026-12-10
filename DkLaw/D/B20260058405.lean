import DkLaw.Basic

namespace DkLaw.D.B20260058405
open DkLaw

def law : Law :=
  ⟨"B20260058405", "/eli/lta/2026/584", "BEKH",
   "Bekendtgørelse om beregning af og fradrag i fleksløntilskud", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 4, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 4, []⟩ (.node .leaf "15" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 7, []⟩ .leaf) "4" ⟨"active", 5, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 4, []⟩ (.node (.node .leaf "7" ⟨"active", 5, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "3", 3⟩, ⟨"§ 1, stk. 1", "12", 0⟩, ⟨"§ 1, stk. 1", "13", 0⟩, ⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2, stk. 1", "3", 0⟩, ⟨"§ 2, stk. 1", "11", 0⟩, ⟨"§ 3, stk. 3", "1", 1⟩, ⟨"§ 3, stk. 4", "3", 2⟩, ⟨"§ 3, stk. 4", "3", 3⟩, ⟨"§ 3, stk. 7", "4", 0⟩, ⟨"§ 3, stk. 7", "13", 0⟩, ⟨"§ 3, stk. 7", "16", 2⟩, ⟨"§ 3, stk. 7", "3", 1⟩, ⟨"§ 3, stk. 7", "3", 2⟩, ⟨"§ 3, stk. 7", "3", 3⟩, ⟨"§ 3, stk. 7", "3", 4⟩, ⟨"§ 3, stk. 7", "3", 5⟩, ⟨"§ 3, stk. 7", "3", 6⟩, ⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 4, stk. 1", "13", 0⟩, ⟨"§ 4, stk. 2", "5", 0⟩, ⟨"§ 4, stk. 2", "11", 0⟩, ⟨"§ 4, stk. 4", "3", 0⟩, ⟨"§ 4, stk. 4", "13", 0⟩, ⟨"§ 4, stk. 5", "3", 0⟩, ⟨"§ 4, stk. 5", "13", 0⟩, ⟨"§ 4, stk. 5", "74 a", 0⟩, ⟨"§ 4, stk. 5", "74 d", 0⟩, ⟨"§ 4, stk. 5", "4", 3⟩, ⟨"§ 5", "3", 6⟩, ⟨"§ 6, stk. 4", "3", 6⟩, ⟨"§ 6, stk. 4", "6", 3⟩, ⟨"§ 7, stk. 2", "3", 2⟩, ⟨"§ 7, stk. 2", "4", 1⟩, ⟨"§ 7, stk. 3", "3", 7⟩, ⟨"§ 7, stk. 3", "7", 2⟩, ⟨"§ 7, stk. 4", "69 l", 0⟩, ⟨"§ 7, stk. 4", "3", 7⟩, ⟨"§ 7, stk. 4", "7", 2⟩, ⟨"§ 7, stk. 5", "3", 7⟩, ⟨"§ 7, stk. 5", "7", 2⟩, ⟨"§ 8", "3", 2⟩, ⟨"§ 8", "3", 3⟩, ⟨"§ 8", "3", 4⟩, ⟨"§ 8", "7", 1⟩, ⟨"§ 8", "7", 2⟩, ⟨"§ 9, stk. 1", "3", 7⟩, ⟨"§ 9, stk. 2", "3", 2⟩, ⟨"§ 9, stk. 2", "4", 1⟩, ⟨"§ 10, stk. 2", "3", 0⟩, ⟨"§ 10, stk. 2", "4", 1⟩, ⟨"§ 11, stk. 1", "3", 0⟩, ⟨"§ 11, stk. 1", "4", 0⟩, ⟨"§ 11, stk. 2", "4", 1⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 12, stk. 1", "1", 1⟩, ⟨"§ 12, stk. 3", "12", 2⟩, ⟨"§ 13, stk. 1", "12", 2⟩, ⟨"§ 14, stk. 4", "7", 4⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 3, stk. 7", "§ 16", "missing_para"⟩, ⟨"§ 4, stk. 5", "§ 74 a", "missing_para"⟩, ⟨"§ 4, stk. 5", "§ 74 d", "missing_para"⟩, ⟨"§ 7, stk. 4", "§ 69 l", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260058405
