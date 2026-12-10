import DkLaw.Basic

namespace DkLaw.D.B20260075605
open DkLaw

def law : Law :=
  ⟨"B20260075605", "/eli/lta/2026/756", "BEKH",
   "Bekendtgørelse om Eksamensudvalget", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 4, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 5, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "1", 2⟩, ⟨"§ 2, stk. 2", "1", 3⟩, ⟨"§ 2, stk. 2", "1", 4⟩, ⟨"§ 2, stk. 3", "1", 2⟩, ⟨"§ 2, stk. 3", "1", 3⟩, ⟨"§ 2, stk. 4", "1", 2⟩, ⟨"§ 2, stk. 4", "1", 3⟩, ⟨"§ 6, stk. 1", "3", 0⟩, ⟨"§ 6, stk. 2", "3", 0⟩, ⟨"§ 7, stk. 2", "3", 0⟩, ⟨"§ 7, stk. 3", "3", 0⟩, ⟨"§ 9", "6", 3⟩, ⟨"§ 10, stk. 3", "1", 0⟩, ⟨"§ 10, stk. 4", "11", 0⟩, ⟨"§ 10, stk. 4", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 10, stk. 4", "§ 11", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260075605
