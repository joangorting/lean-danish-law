import DkLaw.Basic

namespace DkLaw.D.B20250088305
open DkLaw

def law : Law :=
  ⟨"B20250088305", "/eli/lta/2025/883", "BEKH",
   "Bekendtgørelse om dokumentation af prisfastsættelsen af kontrollerede transaktioner", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 4, []⟩ (.node .leaf "4" ⟨"active", 5, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 4, []⟩ (.node .leaf "8" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "4", 0⟩, ⟨"§ 2, stk. 1", "5", 0⟩, ⟨"§ 2, stk. 2", "4", 0⟩, ⟨"§ 2, stk. 2", "5", 0⟩, ⟨"§ 3, stk. 1", "5", 0⟩, ⟨"§ 3, stk. 2", "5", 0⟩, ⟨"§ 3, stk. 3", "5", 0⟩, ⟨"§ 3, stk. 3", "39", 2⟩, ⟨"§ 3, stk. 4", "39", 2⟩, ⟨"§ 6", "4", 0⟩, ⟨"§ 6", "5", 0⟩, ⟨"§ 6", "2", 3⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 3, stk. 3", "§ 39", "missing_para"⟩, ⟨"§ 3, stk. 4", "§ 39", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250088305
