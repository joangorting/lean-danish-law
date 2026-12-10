import DkLaw.Basic

namespace DkLaw.D.B20250054405
open DkLaw

def law : Law :=
  ⟨"B20250054405", "/eli/lta/2025/544", "BEKH",
   "Bekendtgørelse om kontrol af beholdere til opbevaring af flydende husdyrgødning og ensilagesaft", "Beholderkontrolbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 6, []⟩ .leaf) "10" ⟨"active", 9, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 3, []⟩ (.node .leaf "17" ⟨"active", 4, []⟩ .leaf))) "18" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 5, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 5, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "4", 0⟩, ⟨"§ 1, stk. 2", "4", 0⟩, ⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 4", "1", 1⟩, ⟨"§ 1, stk. 4", "1", 2⟩, ⟨"§ 1, stk. 5", "1", 4⟩, ⟨"§ 1, stk. 6", "1", 5⟩, ⟨"§ 2, stk. 1", "4", 0⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 3, stk. 1", "8", 0⟩, ⟨"§ 3, stk. 2", "1", 4⟩, ⟨"§ 3, stk. 2", "2", 1⟩, ⟨"§ 3, stk. 2", "9", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 3, stk. 5", "1", 1⟩, ⟨"§ 3, stk. 5", "1", 2⟩, ⟨"§ 3, stk. 5", "4", 0⟩, ⟨"§ 3, stk. 5", "3", 4⟩, ⟨"§ 4", "1", 0⟩, ⟨"§ 4", "2", 0⟩, ⟨"§ 6", "4", 0⟩, ⟨"§ 6", "8", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 8, stk. 5", "8", 3⟩, ⟨"§ 9", "8", 3⟩, ⟨"§ 9", "3", 0⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 10, stk. 5", "8", 5⟩, ⟨"§ 10, stk. 6", "10", 2⟩, ⟨"§ 10, stk. 6", "10", 4⟩, ⟨"§ 10, stk. 6", "10", 5⟩, ⟨"§ 10, stk. 8", "9", 0⟩, ⟨"§ 10, stk. 9", "5", 0⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 13", "2", 1⟩, ⟨"§ 13", "8", 3⟩, ⟨"§ 14, stk. 1", "1", 1⟩, ⟨"§ 14, stk. 1", "1", 2⟩, ⟨"§ 14, stk. 1", "3", 4⟩, ⟨"§ 14, stk. 1", "3", 5⟩, ⟨"§ 14, stk. 1", "2", 1⟩, ⟨"§ 14, stk. 1", "8", 3⟩, ⟨"§ 16, stk. 1", "1", 0⟩, ⟨"§ 16, stk. 1", "2", 0⟩, ⟨"§ 16, stk. 3", "16", 2⟩, ⟨"§ 17, stk. 1", "16", 1⟩, ⟨"§ 17, stk. 1", "16", 2⟩, ⟨"§ 17, stk. 1", "3", 6⟩, ⟨"§ 17, stk. 2", "16", 1⟩, ⟨"§ 17, stk. 2", "16", 2⟩, ⟨"§ 17, stk. 3", "17", 1⟩, ⟨"§ 17, stk. 4", "23", 0⟩, ⟨"§ 18, stk. 3", "18", 1⟩, ⟨"§ 18, stk. 4", "18", 1⟩, ⟨"§ 19, stk. 1", "16", 1⟩, ⟨"§ 19, stk. 1", "16", 2⟩, ⟨"§ 19, stk. 2", "16", 1⟩, ⟨"§ 19, stk. 2", "16", 2⟩, ⟨"§ 19, stk. 2", "19", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 17, stk. 1", "§ 3, stk. 6", "stk_out_of_range"⟩, ⟨"§ 17, stk. 4", "§ 23", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250054405
