import DkLaw.Basic

namespace DkLaw.D.B20230006005
open DkLaw

def law : Law :=
  ⟨"B20230006005", "/eli/lta/2023/60", "BEKH",
   "Bekendtgørelse om jordressourcens anvendelse til dyrkning og natur", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 5, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 6, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 4", "3", 2⟩, ⟨"§ 3, stk. 4", "3", 3⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 5, stk. 1", "7", 1⟩, ⟨"§ 5, stk. 2", "6", 0⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 7, stk. 3", "7", 2⟩, ⟨"§ 7, stk. 3", "7", 4⟩, ⟨"§ 7, stk. 4", "7", 2⟩, ⟨"§ 7, stk. 6", "7", 4⟩, ⟨"§ 9, stk. 3", "4", 1⟩, ⟨"§ 10, stk. 1", "6", 1⟩, ⟨"§ 10, stk. 1", "7", 1⟩, ⟨"§ 10, stk. 1", "9", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230006005
