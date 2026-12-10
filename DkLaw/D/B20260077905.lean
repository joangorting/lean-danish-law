import DkLaw.Basic

namespace DkLaw.D.B20260077905
open DkLaw

def law : Law :=
  ⟨"B20260077905", "/eli/lta/2026/779", "BEKH",
   "Bekendtgørelse om betaling for myndighedsbehandling i Energistyrelsen", "Betalingsbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 9, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 2, []⟩ .leaf))) "19" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 5, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 8, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 11, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 2⟩, ⟨"§ 1, stk. 1", "2", 3⟩, ⟨"§ 1, stk. 2", "2", 2⟩, ⟨"§ 1, stk. 2", "2", 3⟩, ⟨"§ 1, stk. 5", "1", 6⟩, ⟨"§ 1, stk. 6", "1", 5⟩, ⟨"§ 1, stk. 9", "1", 1⟩, ⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 2, stk. 2", "1", 0⟩, ⟨"§ 2, stk. 3", "1", 0⟩, ⟨"§ 2, stk. 3", "2", 2⟩, ⟨"§ 2, stk. 4", "2", 3⟩, ⟨"§ 3, stk. 1", "1", 6⟩, ⟨"§ 4, stk. 1", "1", 5⟩, ⟨"§ 4, stk. 3", "3", 2⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 5, stk. 4", "5", 1⟩, ⟨"§ 5, stk. 5", "5", 1⟩, ⟨"§ 5, stk. 6", "5", 1⟩, ⟨"§ 5, stk. 7", "5", 3⟩, ⟨"§ 5, stk. 7", "5", 4⟩, ⟨"§ 5, stk. 7", "5", 5⟩, ⟨"§ 5, stk. 7", "5", 6⟩, ⟨"§ 5, stk. 8", "5", 2⟩, ⟨"§ 5, stk. 8", "5", 3⟩, ⟨"§ 5, stk. 8", "5", 4⟩, ⟨"§ 5, stk. 8", "5", 5⟩, ⟨"§ 5, stk. 8", "5", 6⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 4", "6", 1⟩, ⟨"§ 6, stk. 5", "6", 1⟩, ⟨"§ 6, stk. 6", "6", 1⟩, ⟨"§ 6, stk. 7", "6", 1⟩, ⟨"§ 6, stk. 8", "6", 1⟩, ⟨"§ 6, stk. 9", "6", 1⟩, ⟨"§ 6, stk. 10", "6", 1⟩, ⟨"§ 6, stk. 10", "6", 2⟩, ⟨"§ 6, stk. 10", "6", 3⟩, ⟨"§ 6, stk. 10", "6", 4⟩, ⟨"§ 6, stk. 10", "6", 5⟩, ⟨"§ 6, stk. 10", "6", 6⟩, ⟨"§ 6, stk. 10", "6", 7⟩, ⟨"§ 6, stk. 10", "6", 8⟩, ⟨"§ 6, stk. 11", "6", 2⟩, ⟨"§ 6, stk. 11", "6", 3⟩, ⟨"§ 6, stk. 11", "6", 4⟩, ⟨"§ 6, stk. 11", "6", 5⟩, ⟨"§ 6, stk. 11", "6", 6⟩, ⟨"§ 6, stk. 11", "6", 7⟩, ⟨"§ 6, stk. 11", "6", 8⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 14, stk. 1", "10", 0⟩, ⟨"§ 14, stk. 1", "13", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260077905
