import DkLaw.Basic

namespace DkLaw.D.B20190045205
open DkLaw

def law : Law :=
  ⟨"B20190045205", "/eli/lta/2019/452", "BEKH",
   "Bekendtgørelse om ansættelse af kunstnerisk og videnskabeligt personale ved de videregående kunstneriske uddannelsesinstitutioner på Uddannelses- og Forskningsministeriets område", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf))) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 6, []⟩ .leaf) "5" ⟨"active", 5, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 4, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "9", 0⟩, ⟨"§ 3, stk. 2", "11", 0⟩, ⟨"§ 4, stk. 1", "10", 0⟩, ⟨"§ 4, stk. 1", "11", 0⟩, ⟨"§ 9, stk. 1", "4", 1⟩, ⟨"§ 10", "4", 4⟩, ⟨"§ 11", "4", 4⟩, ⟨"§ 11", "4", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190045205
