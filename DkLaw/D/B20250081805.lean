import DkLaw.Basic

namespace DkLaw.D.B20250081805
open DkLaw

def law : Law :=
  ⟨"B20250081805", "/eli/lta/2025/818", "BEKH",
   "Bekendtgørelse om statsgaranti, garantiprovision og aflønningsprovision i forbindelse med finansiering af almene boliger og friplejeboliger", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 6, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 5, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 5, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "4", 3⟩, ⟨"§ 3, stk. 1", "4", 0⟩, ⟨"§ 3, stk. 1", "4", 2⟩, ⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 7, stk. 1", "91", 13⟩, ⟨"§ 7, stk. 1", "91", 15⟩, ⟨"§ 7, stk. 2", "91", 13⟩, ⟨"§ 7, stk. 2", "91", 15⟩, ⟨"§ 7, stk. 3", "4", 1⟩, ⟨"§ 7, stk. 5", "4", 1⟩, ⟨"§ 8", "7", 0⟩, ⟨"§ 9", "8", 0⟩, ⟨"§ 10, stk. 2", "3", 0⟩, ⟨"§ 10, stk. 3", "4", 1⟩, ⟨"§ 10, stk. 4", "4", 4⟩, ⟨"§ 11, stk. 2", "3", 0⟩, ⟨"§ 11, stk. 3", "4", 1⟩, ⟨"§ 11, stk. 4", "4", 4⟩, ⟨"§ 11, stk. 5", "3", 0⟩, ⟨"§ 11, stk. 6", "11", 5⟩, ⟨"§ 13, stk. 3", "7", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 7, stk. 1", "§ 91", "missing_para"⟩, ⟨"§ 7, stk. 1", "§ 91", "missing_para"⟩, ⟨"§ 7, stk. 2", "§ 91", "missing_para"⟩, ⟨"§ 7, stk. 2", "§ 91", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250081805
