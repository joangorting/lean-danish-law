import DkLaw.Basic

namespace DkLaw.D.B20230014005
open DkLaw

def law : Law :=
  ⟨"B20230014005", "/eli/lta/2023/140", "BEKH",
   "Bekendtgørelse om landsplandirektiv for en 400 kV højspændingsforbindelse fra Endrup til Idomlund i Vestjylland med tilhørende tekniske anlæg", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 5, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 3, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 5, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "7", 0⟩, ⟨"§ 2", "8", 0⟩, ⟨"§ 2", "10", 0⟩, ⟨"§ 2", "11", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5", "4", 1⟩, ⟨"§ 5", "4", 2⟩, ⟨"§ 6, stk. 1", "4", 1⟩, ⟨"§ 6, stk. 1", "4", 2⟩, ⟨"§ 7, stk. 1", "4", 1⟩, ⟨"§ 7, stk. 1", "4", 2⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 8, stk. 1", "4", 0⟩, ⟨"§ 8, stk. 4", "7", 0⟩, ⟨"§ 8, stk. 5", "4", 1⟩, ⟨"§ 10, stk. 1", "9", 0⟩, ⟨"§ 11, stk. 1", "10", 1⟩, ⟨"§ 11, stk. 1", "10", 2⟩, ⟨"§ 11, stk. 3", "10", 1⟩, ⟨"§ 11, stk. 3", "10", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230014005
