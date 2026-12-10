import DkLaw.Basic

namespace DkLaw.D.B20250058705
open DkLaw

def law : Law :=
  ⟨"B20250058705", "/eli/lta/2025/587", "BEKH",
   "Bekendtgørelse om bidrag til Garantifonden for skadesforsikringsselskaber", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node (.node .leaf "3" ⟨"active", 5, []⟩ .leaf) "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 5, []⟩ (.node .leaf "9" ⟨"active", 5, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 1⟩, ⟨"§ 2, stk. 1", "1", 2⟩, ⟨"§ 2, stk. 2", "1", 1⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 3, stk. 1", "1", 1⟩, ⟨"§ 3, stk. 1", "2", 1⟩, ⟨"§ 3, stk. 2", "1", 1⟩, ⟨"§ 3, stk. 2", "2", 1⟩, ⟨"§ 3, stk. 3", "1", 1⟩, ⟨"§ 3, stk. 3", "2", 1⟩, ⟨"§ 3, stk. 4", "1", 1⟩, ⟨"§ 3, stk. 4", "2", 1⟩, ⟨"§ 3, stk. 5", "2", 1⟩, ⟨"§ 3, stk. 5", "4", 1⟩, ⟨"§ 3, stk. 5", "5", 1⟩, ⟨"§ 3, stk. 5", "8", 1⟩, ⟨"§ 3, stk. 5", "8", 2⟩, ⟨"§ 4, stk. 1", "1", 1⟩, ⟨"§ 4, stk. 2", "1", 1⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 5, stk. 1", "1", 1⟩, ⟨"§ 5, stk. 1", "4", 1⟩, ⟨"§ 5, stk. 2", "1", 1⟩, ⟨"§ 5, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 6, stk. 2", "4", 1⟩, ⟨"§ 6, stk. 2", "5", 1⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 3", "4", 1⟩, ⟨"§ 6, stk. 3", "5", 1⟩, ⟨"§ 7", "8", 0⟩, ⟨"§ 7", "9", 0⟩, ⟨"§ 8, stk. 1", "1", 1⟩, ⟨"§ 8, stk. 2", "1", 1⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 8, stk. 5", "9", 3⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 9, stk. 3", "8", 4⟩, ⟨"§ 9, stk. 5", "8", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250058705
