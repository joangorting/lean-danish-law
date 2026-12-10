import DkLaw.Basic

namespace DkLaw.D.B20180112305
open DkLaw

def law : Law :=
  ⟨"B20180112305", "/eli/lta/2018/1123", "BEKH",
   "Bekendtgørelse om ansættelse af kunstnerisk/videnskabeligt personale ved visse uddannelsesinstitutioner under Kulturministeriet", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node .leaf "18" ⟨"active", 3, []⟩ .leaf))) "19" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 2, []⟩ (.node (.node .leaf "3" ⟨"active", 6, []⟩ .leaf) "4" ⟨"active", 5, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "8", 0⟩, ⟨"§ 2, stk. 2", "10", 0⟩, ⟨"§ 3, stk. 1", "9", 0⟩, ⟨"§ 3, stk. 1", "10", 0⟩, ⟨"§ 8, stk. 1", "3", 1⟩, ⟨"§ 9", "3", 4⟩, ⟨"§ 10", "3", 4⟩, ⟨"§ 10", "3", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20180112305
