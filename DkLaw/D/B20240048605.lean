import DkLaw.Basic

namespace DkLaw.D.B20240048605
open DkLaw

def law : Law :=
  ⟨"B20240048605", "/eli/lta/2024/486", "BEKH",
   "Bekendtgørelse om lægers og tandlægers pligt til at anmelde erhvervssygdomme til Arbejdstilsynet og Arbejdsmarkedets Erhvervssikring", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 5, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 4, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "3", 0⟩, ⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 3, stk. 3", "5", 0⟩, ⟨"§ 3, stk. 4", "3", 1⟩, ⟨"§ 4", "3", 1⟩, ⟨"§ 5, stk. 1", "3", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 7", "5", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 10, stk. 1", "3", 1⟩, ⟨"§ 10, stk. 1", "3", 2⟩, ⟨"§ 10, stk. 1", "3", 3⟩, ⟨"§ 10, stk. 1", "5", 1⟩, ⟨"§ 10, stk. 1", "6", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240048605
