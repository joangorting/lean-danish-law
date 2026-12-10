import DkLaw.Basic

namespace DkLaw.D.B20250146605
open DkLaw

def law : Law :=
  ⟨"B20250146605", "/eli/lta/2025/1466", "BEKH",
   "Bekendtgørelse om brugerbetaling for godkendelse m.v. og tilsyn efter lov om miljøbeskyttelse og lov om husdyrbrug og anvendelse af gødning m.v.", "Brugerbetalingsbekendtgørelsen",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 4, []⟩ (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 0⟩, ⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2, stk. 1", "33", 0⟩, ⟨"§ 2, stk. 3", "1", 0⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 3", "1", 0⟩, ⟨"§ 3", "2", 1⟩, ⟨"§ 3", "7", 0⟩, ⟨"§ 3", "9", 0⟩, ⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 4, stk. 1", "5", 0⟩, ⟨"§ 4, stk. 1", "6", 0⟩, ⟨"§ 4, stk. 1", "7", 0⟩, ⟨"§ 4, stk. 1", "8", 0⟩, ⟨"§ 4, stk. 1", "4", 2⟩, ⟨"§ 5, stk. 1", "1", 0⟩, ⟨"§ 5, stk. 3", "1", 1⟩, ⟨"§ 5, stk. 3", "2", 1⟩, ⟨"§ 6, stk. 1", "4", 0⟩, ⟨"§ 7, stk. 1", "1", 0⟩, ⟨"§ 7, stk. 1", "5", 0⟩, ⟨"§ 7, stk. 1", "7", 2⟩, ⟨"§ 7, stk. 1", "7", 3⟩, ⟨"§ 7, stk. 2", "1", 0⟩, ⟨"§ 7, stk. 3", "1", 0⟩, ⟨"§ 7, stk. 3", "3", 0⟩, ⟨"§ 9, stk. 1", "1", 0⟩, ⟨"§ 9, stk. 1", "9", 2⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 9, stk. 3", "9", 2⟩, ⟨"§ 12, stk. 4", "5", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2, stk. 1", "§ 33", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250146605
