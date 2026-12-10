import DkLaw.Basic

namespace DkLaw.D.B20150138905
open DkLaw

def law : Law :=
  ⟨"B20150138905", "/eli/lta/2015/1389", "BEKH",
   "Bekendtgørelse om anvendelse af og kontrol med principper for god laboratoriepraksis (GLP) for kemiske stoffer og blandinger og GLP-inspektion samt gebyrer herfor", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 2, []⟩ .leaf)) "15" ⟨"active", 6, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 2, []⟩ (.node (.node .leaf "19" ⟨"active", 6, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf))) "20" ⟨"active", 5, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 4, []⟩ .leaf) "22" ⟨"active", 6, []⟩ (.node .leaf "23" ⟨"active", 1, []⟩ .leaf)) "24" ⟨"active", 3, []⟩ (.node (.node .leaf "25" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 11, stk. 1", "5", 1⟩, ⟨"§ 15, stk. 3", "12", 0⟩, ⟨"§ 17, stk. 2", "18", 0⟩, ⟨"§ 17, stk. 2", "21", 0⟩, ⟨"§ 18, stk. 2", "19", 0⟩, ⟨"§ 19, stk. 6", "19", 4⟩, ⟨"§ 19, stk. 6", "19", 5⟩, ⟨"§ 21, stk. 4", "21", 1⟩, ⟨"§ 22, stk. 4", "22", 3⟩, ⟨"§ 24, stk. 1", "6", 0⟩, ⟨"§ 24, stk. 1", "8", 0⟩, ⟨"§ 24, stk. 1", "12", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20150138905
