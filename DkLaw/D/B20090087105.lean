import DkLaw.Basic

namespace DkLaw.D.B20090087105
open DkLaw

def law : Law :=
  ⟨"B20090087105", "/eli/lta/2009/871", "BEKH",
   "Bekendtgørelse om betaling for visse uddannelsesaktiviteter på Kulturministeriets område i forbindelse med lov om en aktiv beskæftigelsesindsats m.m.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 3, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf))) "19" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "3", 0⟩, ⟨"§ 4, stk. 1", "2", 0⟩, ⟨"§ 5", "2", 1⟩, ⟨"§ 5", "3", 0⟩, ⟨"§ 5", "8", 0⟩, ⟨"§ 5", "10", 0⟩, ⟨"§ 6, stk. 2", "9", 0⟩, ⟨"§ 6, stk. 2", "11", 0⟩, ⟨"§ 8, stk. 1", "4", 0⟩, ⟨"§ 8, stk. 2", "5", 0⟩, ⟨"§ 9", "6", 0⟩, ⟨"§ 10, stk. 1", "5", 0⟩, ⟨"§ 10, stk. 2", "5", 0⟩, ⟨"§ 11", "6", 0⟩, ⟨"§ 12", "13", 0⟩, ⟨"§ 13, stk. 1", "12", 0⟩, ⟨"§ 14, stk. 1", "6", 0⟩, ⟨"§ 14, stk. 1", "11", 0⟩, ⟨"§ 14, stk. 1", "17", 0⟩, ⟨"§ 14, stk. 1", "10", 0⟩, ⟨"§ 14, stk. 2", "10", 0⟩, ⟨"§ 14, stk. 2", "18", 0⟩, ⟨"§ 15, stk. 1", "17", 0⟩, ⟨"§ 15, stk. 1", "7", 0⟩, ⟨"§ 15, stk. 2", "10", 0⟩, ⟨"§ 15, stk. 2", "18", 0⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 16, stk. 1", "15", 1⟩, ⟨"§ 16, stk. 1", "15", 2⟩, ⟨"§ 17, stk. 1", "10", 0⟩, ⟨"§ 17, stk. 1", "18", 0⟩, ⟨"§ 17, stk. 2", "16", 2⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 18", "14", 0⟩, ⟨"§ 18", "15", 2⟩, ⟨"§ 18", "17", 1⟩, ⟨"§ 18", "10", 0⟩, ⟨"§ 21", "13", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20090087105
