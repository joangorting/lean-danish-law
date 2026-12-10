import DkLaw.Basic

namespace DkLaw.D.B20240148205
open DkLaw

def law : Law :=
  ⟨"B20240148205", "/eli/lta/2024/1482", "BEKH",
   "Bekendtgørelse om den risikofrie rentekurve, matchtilpasning og volatilitetsjustering for gruppe 1-forsikringsselskaber", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 8, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 6, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 4", "2", 1⟩, ⟨"§ 3, stk. 5", "4", 1⟩, ⟨"§ 3, stk. 6", "3", 5⟩, ⟨"§ 3, stk. 8", "3", 1⟩, ⟨"§ 3, stk. 8", "3", 3⟩, ⟨"§ 5, stk. 4", "5", 3⟩, ⟨"§ 5, stk. 4", "5", 5⟩, ⟨"§ 6, stk. 4", "6", 3⟩, ⟨"§ 8, stk. 1", "3", 4⟩, ⟨"§ 8, stk. 1", "3", 5⟩, ⟨"§ 8, stk. 1", "3", 6⟩, ⟨"§ 8, stk. 1", "3", 7⟩, ⟨"§ 8, stk. 1", "3", 8⟩, ⟨"§ 8, stk. 1", "5", 0⟩, ⟨"§ 8, stk. 1", "6", 2⟩, ⟨"§ 8, stk. 1", "6", 3⟩, ⟨"§ 8, stk. 1", "6", 4⟩, ⟨"§ 8, stk. 1", "6", 5⟩, ⟨"§ 8, stk. 1", "6", 6⟩, ⟨"§ 8, stk. 1", "7", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240148205
