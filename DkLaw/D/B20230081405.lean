import DkLaw.Basic

namespace DkLaw.D.B20230081405
open DkLaw

def law : Law :=
  ⟨"B20230081405", "/eli/lta/2023/814", "BEKH",
   "Bekendtgørelse om forsikring eller anden garanti til dækning af rederens ansvar over for de søfarende og skibsføreren i tilfælde af misligholdelse af ansættelsesforholdet", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 6, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 6, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "3", 2⟩, ⟨"§ 3, stk. 1", "3", 3⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 5", "3", 6⟩, ⟨"§ 3, stk. 5", "3", 1⟩, ⟨"§ 4", "3", 6⟩, ⟨"§ 4", "5", 0⟩, ⟨"§ 4", "7", 0⟩, ⟨"§ 5, stk. 1", "7", 0⟩, ⟨"§ 5, stk. 2", "7", 1⟩, ⟨"§ 6, stk. 1", "2", 0⟩, ⟨"§ 6, stk. 2", "3", 0⟩, ⟨"§ 6, stk. 3", "3", 0⟩, ⟨"§ 7, stk. 1", "2", 0⟩, ⟨"§ 7, stk. 1", "3", 0⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 7, stk. 4", "3", 3⟩, ⟨"§ 7, stk. 5", "5", 2⟩, ⟨"§ 8, stk. 1", "5", 1⟩, ⟨"§ 8, stk. 2", "5", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230081405
