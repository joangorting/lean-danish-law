import DkLaw.Basic

namespace DkLaw.D.B20250045405
open DkLaw

def law : Law :=
  ⟨"B20250045405", "/eli/lta/2025/454", "BEKH",
   "Bekendtgørelse om verifikatorers og uafhængige erklæringsudbyderes uafhængighed", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 1⟩, ⟨"§ 2, stk. 2", "3", 0⟩, ⟨"§ 2, stk. 2", "4", 0⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 3, stk. 1", "2", 1⟩, ⟨"§ 3, stk. 1", "1", 1⟩, ⟨"§ 4, stk. 1", "2", 1⟩, ⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 5, stk. 1", "5", 2⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 4", "5", 2⟩, ⟨"§ 6, stk. 1", "1", 1⟩, ⟨"§ 6, stk. 1", "2", 0⟩, ⟨"§ 6, stk. 1", "2", 3⟩, ⟨"§ 6, stk. 1", "2", 1⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 7, stk. 1", "2", 0⟩, ⟨"§ 7, stk. 1", "6", 0⟩, ⟨"§ 8, stk. 1", "2", 0⟩, ⟨"§ 8, stk. 1", "5", 0⟩, ⟨"§ 8, stk. 1", "6", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250045405
