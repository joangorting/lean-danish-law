import DkLaw.Basic

namespace DkLaw.D.B20260033005
open DkLaw

def law : Law :=
  ⟨"B20260033005", "/eli/lta/2026/330", "BEKH",
   "Bekendtgørelse om a-kassernes opkrævning af tilbagebetalingsbeløb og slettelse af medlemskab på grund af gæld", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "17" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 5, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 3", "3", 0⟩, ⟨"§ 2, stk. 3", "11", 0⟩, ⟨"§ 2, stk. 4", "12", 0⟩, ⟨"§ 2, stk. 4", "16", 0⟩, ⟨"§ 3, stk. 1", "6", 0⟩, ⟨"§ 3, stk. 1", "11", 0⟩, ⟨"§ 3, stk. 2", "12", 0⟩, ⟨"§ 3, stk. 2", "13", 0⟩, ⟨"§ 5, stk. 1", "86", 1⟩, ⟨"§ 5, stk. 1", "86", 12⟩, ⟨"§ 5, stk. 1", "87 a", 3⟩, ⟨"§ 5, stk. 1", "87 b", 3⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 8, stk. 1", "10", 0⟩, ⟨"§ 8, stk. 3", "7", 0⟩, ⟨"§ 10, stk. 3", "10", 2⟩, ⟨"§ 10, stk. 3", "10", 4⟩, ⟨"§ 10, stk. 4", "10", 3⟩, ⟨"§ 16", "12", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 5, stk. 1", "§ 86", "missing_para"⟩, ⟨"§ 5, stk. 1", "§ 86", "missing_para"⟩, ⟨"§ 5, stk. 1", "§ 87 a", "missing_para"⟩, ⟨"§ 5, stk. 1", "§ 87 b", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260033005
