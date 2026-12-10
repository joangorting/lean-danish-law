import DkLaw.Basic

namespace DkLaw.D.B20250117905
open DkLaw

def law : Law :=
  ⟨"B20250117905", "/eli/lta/2025/1179", "BEKH",
   "Bekendtgørelse om pålagt tilslutning til kollektive varmeforsyningsanlæg og forbud mod visse opvarmningssystemer", "Tilslutningsbekendtgørelsen",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 4, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf))) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 3, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 5, []⟩ (.node (.node .leaf "8" ⟨"active", 5, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "8", 0⟩, ⟨"§ 1, stk. 2", "6", 0⟩, ⟨"§ 3", "1", 0⟩, ⟨"§ 4", "1", 0⟩, ⟨"§ 5, stk. 1", "3", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 7, stk. 4", "7", 1⟩, ⟨"§ 7, stk. 5", "7", 1⟩, ⟨"§ 8, stk. 3", "2", 0⟩, ⟨"§ 8, stk. 5", "8", 1⟩, ⟨"§ 8, stk. 5", "8", 2⟩, ⟨"§ 9, stk. 3", "2", 0⟩, ⟨"§ 10", "8", 0⟩, ⟨"§ 11", "8", 0⟩, ⟨"§ 13, stk. 1", "3", 0⟩, ⟨"§ 13, stk. 1", "5", 0⟩, ⟨"§ 13, stk. 1", "7", 3⟩, ⟨"§ 13, stk. 1", "8", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250117905
