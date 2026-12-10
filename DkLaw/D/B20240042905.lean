import DkLaw.Basic

namespace DkLaw.D.B20240042905
open DkLaw

def law : Law :=
  ⟨"B20240042905", "/eli/lta/2024/429", "BEKH",
   "Bekendtgørelse om tilskud til grøn omstilling akvakultur - udviklingsprojekter samt udvikling af erhvervsmæssig tangproduktion", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 5, []⟩ .leaf) "13" ⟨"active", 3, []⟩ .leaf)) "14" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 4, []⟩ .leaf) "16" ⟨"active", 4, []⟩ .leaf) "17" ⟨"active", 6, []⟩ (.node (.node .leaf "18" ⟨"active", 6, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 3, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 6, stk. 1", "7", 0⟩, ⟨"§ 6, stk. 1", "8", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 8, stk. 2", "1", 2⟩, ⟨"§ 13, stk. 1", "1", 0⟩, ⟨"§ 14, stk. 2", "13", 0⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 15, stk. 4", "20", 0⟩, ⟨"§ 16, stk. 3", "16", 1⟩, ⟨"§ 16, stk. 4", "20", 0⟩, ⟨"§ 17, stk. 3", "7", 0⟩, ⟨"§ 17, stk. 3", "8", 0⟩, ⟨"§ 17, stk. 6", "20", 0⟩, ⟨"§ 18, stk. 1", "14", 0⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 20, stk. 1", "9", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240042905
