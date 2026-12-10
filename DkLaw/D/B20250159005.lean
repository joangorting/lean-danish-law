import DkLaw.Basic

namespace DkLaw.D.B20250159005
open DkLaw

def law : Law :=
  ⟨"B20250159005", "/eli/lta/2025/1590", "BEKH",
   "Bekendtgørelse om Lægemiddelstyrelsens midlertidige drift af apotek samt erstatning ved nedlæggelse af apotek m.v.", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 12, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 5, []⟩ .leaf)) "4" ⟨"active", 6, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 6, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 4, []⟩ (.node (.node .leaf "8" ⟨"active", 8, []⟩ .leaf) "9" ⟨"active", 8, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "4", 6⟩, ⟨"§ 3, stk. 3", "4", 6⟩, ⟨"§ 5, stk. 1", "6", 0⟩, ⟨"§ 5, stk. 2", "6", 0⟩, ⟨"§ 5, stk. 3", "3", 4⟩, ⟨"§ 5, stk. 3", "6", 0⟩, ⟨"§ 5, stk. 4", "6", 0⟩, ⟨"§ 5, stk. 5", "6", 0⟩, ⟨"§ 6", "5", 0⟩, ⟨"§ 7, stk. 4", "7", 3⟩, ⟨"§ 8, stk. 6", "8", 5⟩, ⟨"§ 9, stk. 3", "9", 2⟩, ⟨"§ 9, stk. 4", "9", 2⟩, ⟨"§ 9, stk. 5", "9", 2⟩, ⟨"§ 9, stk. 7", "9", 2⟩, ⟨"§ 9, stk. 8", "9", 2⟩, ⟨"§ 9, stk. 8", "9", 7⟩, ⟨"§ 10, stk. 3", "10", 2⟩, ⟨"§ 10, stk. 4", "10", 1⟩, ⟨"§ 10, stk. 9", "10", 4⟩, ⟨"§ 10, stk. 11", "3", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250159005
