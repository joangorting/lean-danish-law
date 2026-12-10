import DkLaw.Basic

namespace DkLaw.D.B20230182205
open DkLaw

def law : Law :=
  ⟨"B20230182205", "/eli/lta/2023/1822", "BEKH",
   "Bekendtgørelse om Omstillingsfonden", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node .leaf "5" ⟨"active", 5, []⟩ .leaf) "6" ⟨"active", 4, []⟩ (.node .leaf "7" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 0⟩, ⟨"§ 1, stk. 1", "3", 0⟩, ⟨"§ 2, stk. 2", "9", 1⟩, ⟨"§ 2, stk. 2", "16 a", 3⟩, ⟨"§ 3, stk. 2", "9", 1⟩, ⟨"§ 3, stk. 2", "16 a", 3⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 4, stk. 1", "1", 2⟩, ⟨"§ 5, stk. 3", "6", 2⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 6, stk. 1", "4", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2, stk. 2", "§ 9", "missing_para"⟩, ⟨"§ 2, stk. 2", "§ 16 a", "missing_para"⟩, ⟨"§ 3, stk. 2", "§ 9", "missing_para"⟩, ⟨"§ 3, stk. 2", "§ 16 a", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230182205
