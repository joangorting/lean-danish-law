import DkLaw.Basic

namespace DkLaw.D.B20210265905
open DkLaw

def law : Law :=
  ⟨"B20210265905", "/eli/lta/2021/2659", "BEKH",
   "Bekendtgørelse om vederlagsordningen for eksemplarfremstilling til privat brug", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 7, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 4, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 5", "1", 1⟩, ⟨"§ 2, stk. 5", "2", 1⟩, ⟨"§ 2, stk. 6", "1", 1⟩, ⟨"§ 2, stk. 6", "2", 3⟩, ⟨"§ 2, stk. 7", "1", 1⟩, ⟨"§ 2, stk. 7", "2", 4⟩, ⟨"§ 4, stk. 1", "7", 0⟩, ⟨"§ 5, stk. 2", "3", 0⟩, ⟨"§ 5, stk. 3", "1", 1⟩, ⟨"§ 6, stk. 1", "1", 1⟩, ⟨"§ 7, stk. 1", "1", 3⟩, ⟨"§ 7, stk. 2", "2", 0⟩, ⟨"§ 8", "1", 1⟩, ⟨"§ 8", "1", 2⟩, ⟨"§ 8", "1", 3⟩, ⟨"§ 8", "3", 0⟩, ⟨"§ 8", "5", 0⟩, ⟨"§ 8", "7", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210265905
