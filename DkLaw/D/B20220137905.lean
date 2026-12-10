import DkLaw.Basic

namespace DkLaw.D.B20220137905
open DkLaw

def law : Law :=
  ⟨"B20220137905", "/eli/lta/2022/1379", "BEKH",
   "Bekendtgørelse om tilskud til brancheorienterede indsatser til fremme af ansvarlig virksomhedsadfærd og due diligence for bæredygtighed", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf))) "19" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 4, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 1", "1", 0⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 6, stk. 1", "1", 0⟩, ⟨"§ 6, stk. 2", "4", 2⟩, ⟨"§ 9, stk. 1", "1", 0⟩, ⟨"§ 9, stk. 1", "6", 0⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 16", "11", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220137905
