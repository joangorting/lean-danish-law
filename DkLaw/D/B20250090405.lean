import DkLaw.Basic

namespace DkLaw.D.B20250090405
open DkLaw

def law : Law :=
  ⟨"B20250090405", "/eli/lta/2025/904", "BEKH",
   "Bekendtgørelse om undersøgelse af indsattes person og opholdsrum m.v. i kriminalforsorgens institutioner (undersøgelsesbekendtgørelsen)", "Undersøgelsesbekendtgørelsen",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 4, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 4, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 4", "5", 1⟩, ⟨"§ 5, stk. 4", "5", 2⟩, ⟨"§ 5, stk. 4", "5", 3⟩, ⟨"§ 10, stk. 1", "12", 1⟩, ⟨"§ 10, stk. 1", "12", 2⟩, ⟨"§ 10, stk. 1", "5", 4⟩, ⟨"§ 10, stk. 1", "7", 2⟩, ⟨"§ 10, stk. 1", "9", 1⟩, ⟨"§ 11, stk. 1", "60", 10⟩, ⟨"§ 11, stk. 1", "8", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 11, stk. 1", "§ 60", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250090405
