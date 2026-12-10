import DkLaw.Basic

namespace DkLaw.D.B20240104605
open DkLaw

def law : Law :=
  ⟨"B20240104605", "/eli/lta/2024/1046", "BEKH",
   "Bekendtgørelse om anmeldelse og registrering af virksomheder og personer i Finanstilsynets hvidvaskregister", "Hvidvaskregistreringsbekendtgørelsen",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 6, []⟩ (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 2, stk. 3", "1", 0⟩, ⟨"§ 2, stk. 5", "2", 4⟩, ⟨"§ 2, stk. 6", "2", 4⟩, ⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 1", "2", 4⟩, ⟨"§ 4", "2", 0⟩, ⟨"§ 5, stk. 3", "2", 0⟩, ⟨"§ 5, stk. 3", "3", 0⟩, ⟨"§ 6, stk. 2", "2", 3⟩, ⟨"§ 7, stk. 1", "1", 0⟩, ⟨"§ 7, stk. 1", "2", 0⟩, ⟨"§ 7, stk. 1", "3", 0⟩, ⟨"§ 7, stk. 2", "2", 3⟩, ⟨"§ 7, stk. 3", "2", 5⟩, ⟨"§ 8", "1", 0⟩, ⟨"§ 8", "2", 3⟩, ⟨"§ 9, stk. 1", "2", 1⟩, ⟨"§ 9, stk. 1", "5", 2⟩, ⟨"§ 9, stk. 1", "7", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240104605
