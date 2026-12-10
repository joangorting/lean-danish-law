import DkLaw.Basic

namespace DkLaw.D.B20250057605
open DkLaw

def law : Law :=
  ⟨"B20250057605", "/eli/lta/2025/576", "BEKH",
   "Bekendtgørelse om klageadgang over screeningsafgørelser efter miljøvurderingsloven for visse projekter på havområdet", "",
   (.node (.node .leaf "1" ⟨"active", 7, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "17", 4⟩, ⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 3", "1", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1, stk. 1", "§ 17", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250057605
