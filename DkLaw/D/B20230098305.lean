import DkLaw.Basic

namespace DkLaw.D.B20230098305
open DkLaw

def law : Law :=
  ⟨"B20230098305", "/eli/lta/2023/983", "BEKH",
   "Bekendtgørelse om opgørelse og afregning af kommunal udligning og tilskud til kommunerne for 2024", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 4, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 4, stk. 1", "5", 1⟩, ⟨"§ 6, stk. 1", "5", 0⟩, ⟨"§ 6, stk. 1", "11", 0⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 14, stk. 1", "13", 0⟩, ⟨"§ 15, stk. 1", "7", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230098305
