import DkLaw.Basic

namespace DkLaw.D.B20260109405
open DkLaw

def law : Law :=
  ⟨"B20260109405", "/eli/lta/2026/1094", "BEKH",
   "Bekendtgørelse om afgørelse af visse klager i Skatteankestyrelsen", "",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "5", 0⟩, ⟨"§ 1, stk. 1", "2", 3⟩, ⟨"§ 2, stk. 3", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1, stk. 1", "§ 5", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260109405
