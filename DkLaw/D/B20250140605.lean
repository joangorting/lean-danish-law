import DkLaw.Basic

namespace DkLaw.D.B20250140605
open DkLaw

def law : Law :=
  ⟨"B20250140605", "/eli/lta/2025/1406", "BEKH",
   "Bekendtgørelse om gasdistributionsselskabers reguleringsregnskaber", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 4, []⟩ (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 6, []⟩ (.node .leaf "8" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "4", 0⟩, ⟨"§ 4, stk. 1", "11", 2⟩, ⟨"§ 4, stk. 2", "11", 0⟩, ⟨"§ 4, stk. 2", "13", 0⟩, ⟨"§ 7, stk. 1", "4", 1⟩, ⟨"§ 7, stk. 1", "5", 3⟩, ⟨"§ 7, stk. 1", "7", 2⟩, ⟨"§ 7, stk. 2", "7", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 4, stk. 1", "§ 11", "missing_para"⟩, ⟨"§ 4, stk. 2", "§ 11", "missing_para"⟩, ⟨"§ 4, stk. 2", "§ 13", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250140605
