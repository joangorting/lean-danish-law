import DkLaw.Basic

namespace DkLaw.D.B20250103205
open DkLaw

def law : Law :=
  ⟨"B20250103205", "/eli/lta/2025/1032", "BEKH",
   "Bekendtgørelse om lystfiskeri efter almindelig tun i 2025", "Tunbekendtgørelsen",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 10, []⟩ .leaf) "4" ⟨"active", 12, []⟩ .leaf)) "5" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 5, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 6", "3", 1⟩, ⟨"§ 3, stk. 6", "3", 2⟩, ⟨"§ 3, stk. 6", "3", 3⟩, ⟨"§ 3, stk. 6", "3", 4⟩, ⟨"§ 3, stk. 6", "3", 5⟩, ⟨"§ 3, stk. 7", "3", 1⟩, ⟨"§ 4, stk. 2", "3", 4⟩, ⟨"§ 4, stk. 8", "4", 7⟩, ⟨"§ 5, stk. 5", "5", 2⟩, ⟨"§ 5, stk. 5", "5", 3⟩, ⟨"§ 5, stk. 5", "5", 4⟩, ⟨"§ 8, stk. 1", "4", 5⟩, ⟨"§ 8, stk. 1", "6", 2⟩, ⟨"§ 8, stk. 1", "4", 7⟩, ⟨"§ 8, stk. 1", "4", 8⟩, ⟨"§ 8, stk. 1", "4", 9⟩, ⟨"§ 9, stk. 1", "4", 1⟩, ⟨"§ 9, stk. 1", "5", 0⟩, ⟨"§ 9, stk. 1", "8", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250103205
