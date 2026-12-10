import DkLaw.Basic

namespace DkLaw.D.B20240098605
open DkLaw

def law : Law :=
  ⟨"B20240098605", "/eli/lta/2024/986", "BEKH",
   "Bekendtgørelse om registrering af faderskab og medmoderskab", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)) "3" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 3, []⟩ .leaf) "5" ⟨"active", 2, []⟩ (.node .leaf "6" ⟨"active", 3, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "11", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 1", "11", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 6, stk. 1", "11", 0⟩, ⟨"§ 6, stk. 2", "11", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 7", "2", 0⟩, ⟨"§ 7", "6", 0⟩, ⟨"§ 7", "8", 0⟩, ⟨"§ 7", "9", 0⟩, ⟨"§ 8", "9", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240098605
