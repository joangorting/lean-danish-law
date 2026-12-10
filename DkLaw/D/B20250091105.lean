import DkLaw.Basic

namespace DkLaw.D.B20250091105
open DkLaw

def law : Law :=
  ⟨"B20250091105", "/eli/lta/2025/911", "BEKH",
   "Bekendtgørelse om talentinitiativer på de videregående uddannelser på Uddannelses- og Forskningsministeriets område", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "15" ⟨"active", 3, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 7, []⟩ (.node (.node .leaf "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "1", 1⟩, ⟨"§ 4, stk. 1", "6", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 6, stk. 1", "13", 2⟩, ⟨"§ 6, stk. 4", "4", 0⟩, ⟨"§ 8, stk. 2", "6", 7⟩, ⟨"§ 10, stk. 1", "1", 1⟩, ⟨"§ 10, stk. 4", "10", 1⟩, ⟨"§ 13, stk. 1", "1", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250091105
