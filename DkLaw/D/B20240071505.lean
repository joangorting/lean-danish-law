import DkLaw.Basic

namespace DkLaw.D.B20240071505
open DkLaw

def law : Law :=
  ⟨"B20240071505", "/eli/lta/2024/715", "BEKH",
   "Bekendtgørelse om grøn pulje", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 4, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 3, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "4", 0⟩, ⟨"§ 3, stk. 2", "5", 0⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 9, stk. 1", "14", 5⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 11, stk. 3", "11", 1⟩, ⟨"§ 12", "10", 0⟩, ⟨"§ 12", "11", 0⟩, ⟨"§ 14", "10", 0⟩, ⟨"§ 14", "11", 0⟩, ⟨"§ 15, stk. 3", "10", 0⟩, ⟨"§ 15, stk. 3", "11", 1⟩, ⟨"§ 15, stk. 3", "11", 2⟩, ⟨"§ 15, stk. 3", "11", 3⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 9, stk. 1", "§ 14, stk. 5", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240071505
