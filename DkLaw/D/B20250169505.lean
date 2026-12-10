import DkLaw.Basic

namespace DkLaw.D.B20250169505
open DkLaw

def law : Law :=
  ⟨"B20250169505", "/eli/lta/2025/1695", "BEKH",
   "Bekendtgørelse om betaling for Arbejdsmarkedets Erhvervssikrings og Ankestyrelsens administration af forhold, der er omfattet af lov om arbejdsskadesikring m.v.", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 10, []⟩ (.node (.node .leaf "2" ⟨"active", 6, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 8, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 3", "2", 2⟩, ⟨"§ 2, stk. 4", "2", 2⟩, ⟨"§ 2, stk. 5", "4", 0⟩, ⟨"§ 2, stk. 5", "7", 0⟩, ⟨"§ 6, stk. 3", "7", 0⟩, ⟨"§ 7, stk. 1", "3", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 8, stk. 4", "2", 0⟩, ⟨"§ 8, stk. 4", "3", 0⟩, ⟨"§ 8, stk. 4", "6", 0⟩, ⟨"§ 8, stk. 6", "8", 4⟩, ⟨"§ 8, stk. 6", "8", 5⟩, ⟨"§ 8, stk. 7", "8", 5⟩, ⟨"§ 9", "1", 0⟩, ⟨"§ 9", "7", 0⟩, ⟨"§ 10, stk. 1", "10", 2⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 11, stk. 2", "11", 3⟩, ⟨"§ 11, stk. 2", "11", 4⟩, ⟨"§ 11, stk. 2", "11", 5⟩, ⟨"§ 11, stk. 2", "11", 6⟩, ⟨"§ 11, stk. 5", "8", 4⟩, ⟨"§ 11, stk. 5", "11", 3⟩, ⟨"§ 11, stk. 5", "11", 4⟩, ⟨"§ 11, stk. 6", "8", 0⟩, ⟨"§ 11, stk. 7", "8", 5⟩, ⟨"§ 11, stk. 7", "11", 6⟩, ⟨"§ 11, stk. 9", "7", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250169505
