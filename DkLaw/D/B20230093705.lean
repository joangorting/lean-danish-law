import DkLaw.Basic

namespace DkLaw.D.B20230093705
open DkLaw

def law : Law :=
  ⟨"B20230093705", "/eli/lta/2023/937", "BEKH",
   "Bekendtgørelse for Færøerne om undersøgelse af indsattes person og opholdsrum m.v. i Færøerne Arrest (undersøgelsesbekendtgørelsen)", "Undersøgelsesbekendtgørelsen",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 9, stk. 1", "11", 1⟩, ⟨"§ 9, stk. 1", "11", 2⟩, ⟨"§ 9, stk. 1", "8", 1⟩, ⟨"§ 10, stk. 1", "7", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230093705
