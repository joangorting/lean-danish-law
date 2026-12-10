import DkLaw.Basic

namespace DkLaw.D.B20250168905
open DkLaw

def law : Law :=
  ⟨"B20250168905", "/eli/lta/2025/1689", "BEKH",
   "Bekendtgørelse om hjælp til personer, der er varetægtsfængslede eller indsatte til afsoning af straf i fængsel eller arresthus, personer, som efter at være dømt til anbringelse eller behandling ophold", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 2, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "2", 0⟩, ⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 3, stk. 2", "2", 0⟩, ⟨"§ 3, stk. 2", "6", 0⟩, ⟨"§ 3, stk. 2", "8", 0⟩, ⟨"§ 4", "2", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 8", "2", 0⟩, ⟨"§ 10, stk. 2", "10", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250168905
