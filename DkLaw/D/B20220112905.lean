import DkLaw.Basic

namespace DkLaw.D.B20220112905
open DkLaw

def law : Law :=
  ⟨"B20220112905", "/eli/lta/2022/1129", "BEKH",
   "Bekendtgørelse om fornyelse af bymidter", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)) "3" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 3, []⟩ .leaf) "5" ⟨"active", 3, []⟩ (.node .leaf "6" ⟨"active", 3, []⟩ .leaf)) "7" ⟨"active", 4, []⟩ (.node (.node .leaf "8" ⟨"active", 4, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "2", 2⟩, ⟨"§ 3, stk. 1", "4", 1⟩, ⟨"§ 4, stk. 1", "4", 3⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 6, stk. 2", "8", 0⟩, ⟨"§ 7, stk. 4", "7", 2⟩, ⟨"§ 8, stk. 1", "3", 0⟩, ⟨"§ 8, stk. 1", "6", 0⟩, ⟨"§ 8, stk. 1", "7", 2⟩, ⟨"§ 8, stk. 1", "8", 1⟩, ⟨"§ 8, stk. 1", "8", 2⟩, ⟨"§ 8, stk. 1", "8", 4⟩, ⟨"§ 8, stk. 1", "8", 5⟩, ⟨"§ 8, stk. 1", "12", 0⟩, ⟨"§ 8, stk. 1", "18", 0⟩, ⟨"§ 8, stk. 1", "20", 0⟩, ⟨"§ 8, stk. 1", "21", 0⟩, ⟨"§ 8, stk. 1", "22", 0⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 8, stk. 4", "8", 1⟩, ⟨"§ 10", "8", 0⟩, ⟨"§ 11", "8", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 8, stk. 1", "§ 8, stk. 5", "stk_out_of_range"⟩, ⟨"§ 8, stk. 1", "§ 18", "missing_para"⟩, ⟨"§ 8, stk. 1", "§ 20", "missing_para"⟩, ⟨"§ 8, stk. 1", "§ 21", "missing_para"⟩, ⟨"§ 8, stk. 1", "§ 22", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220112905
