import DkLaw.Basic

namespace DkLaw.D.B20090114805
open DkLaw

def law : Law :=
  ⟨"B20090114805", "/eli/lta/2009/1148", "BEKH",
   "Bekendtgørelse om iværksættelse af anbringelse i anstalt", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 5, []⟩ .leaf) "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 4, []⟩ (.node (.node .leaf "19" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf))) "20" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 4, []⟩ .leaf) "22" ⟨"active", 3, []⟩ (.node .leaf "23" ⟨"active", 2, []⟩ .leaf)) "24" ⟨"active", 1, []⟩ (.node (.node .leaf "25" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 4, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 5, []⟩ .leaf) "7" ⟨"active", 4, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 1", "3", 4⟩, ⟨"§ 6, stk. 1", "9", 0⟩, ⟨"§ 6, stk. 1", "16", 0⟩, ⟨"§ 6, stk. 3", "17", 0⟩, ⟨"§ 6, stk. 3", "18", 0⟩, ⟨"§ 8, stk. 3", "14", 0⟩, ⟨"§ 8, stk. 3", "15", 0⟩, ⟨"§ 18, stk. 1", "17", 0⟩, ⟨"§ 18, stk. 1", "14", 0⟩, ⟨"§ 18, stk. 1", "15", 0⟩, ⟨"§ 18, stk. 4", "16", 2⟩, ⟨"§ 18, stk. 4", "16", 3⟩, ⟨"§ 18, stk. 4", "16", 4⟩, ⟨"§ 18, stk. 4", "16", 5⟩, ⟨"§ 19, stk. 2", "7", 4⟩, ⟨"§ 20, stk. 3", "16", 2⟩, ⟨"§ 20, stk. 3", "16", 4⟩, ⟨"§ 20, stk. 3", "16", 5⟩, ⟨"§ 21, stk. 3", "16", 2⟩, ⟨"§ 21, stk. 3", "16", 4⟩, ⟨"§ 21, stk. 3", "16", 5⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20090114805
