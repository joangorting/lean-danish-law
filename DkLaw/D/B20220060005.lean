import DkLaw.Basic

namespace DkLaw.D.B20220060005
open DkLaw

def law : Law :=
  ⟨"B20220060005", "/eli/lta/2022/600", "BEKH",
   "Bekendtgørelse om landsplandirektiv for gastransmissions- og gasdistributionsledning med tilhørende tekniske anlæg", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 3, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "7", 0⟩, ⟨"§ 2", "10", 0⟩, ⟨"§ 2", "12", 0⟩, ⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 6, stk. 1", "4", 1⟩, ⟨"§ 6, stk. 1", "4", 2⟩, ⟨"§ 12, stk. 1", "11", 0⟩, ⟨"§ 12, stk. 1", "12", 2⟩, ⟨"§ 12, stk. 1", "12", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220060005
