import DkLaw.Basic

namespace DkLaw.D.B20250046005
open DkLaw

def law : Law :=
  ⟨"B20250046005", "/eli/lta/2025/460", "BEKH",
   "Bekendtgørelse om den statslige låne- og garantiordning i Danmarks Eksport- og Investeringsfond til styrkelse af dansk erhvervslivs engagement i Afrika gennem samhandel og investeringer", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 6, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 3, []⟩ (.node .leaf "7" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 5⟩, ⟨"§ 2, stk. 3", "2", 5⟩, ⟨"§ 5, stk. 1", "8", 0⟩, ⟨"§ 5, stk. 3", "5", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 5, stk. 1", "§ 8", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250046005
