import DkLaw.Basic

namespace DkLaw.D.B20230021005
open DkLaw

def law : Law :=
  ⟨"B20230021005", "/eli/lta/2023/210", "BEKH",
   "Bekendtgørelse om gasleverandørers indberetning af priser, tariffer, rabatter og vilkår til prisportalen for forbrugere på det danske detailmarked for gas", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 7, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node .leaf "8" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "2", 0⟩, ⟨"§ 3, stk. 5", "3", 3⟩, ⟨"§ 4", "3", 0⟩, ⟨"§ 4", "3", 3⟩, ⟨"§ 5", "3", 0⟩, ⟨"§ 5", "4", 0⟩, ⟨"§ 7, stk. 1", "6", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230021005
