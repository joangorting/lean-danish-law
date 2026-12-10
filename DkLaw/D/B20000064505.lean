import DkLaw.Basic

namespace DkLaw.D.B20000064505
open DkLaw

def law : Law :=
  ⟨"B20000064505", "/eli/lta/2000/645", "BEKH",
   "Bekendtgørelse om ophævelse af visse uddannelsesbekendtgørelser om korte videregående uddannelser under Undervisningsministeriets område og om overgangsregler", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 4, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "1", 0⟩, ⟨"§ 2, stk. 3", "1", 0⟩, ⟨"§ 2, stk. 3", "2", 2⟩, ⟨"§ 2, stk. 4", "2", 2⟩, ⟨"§ 2, stk. 4", "2", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20000064505
