import DkLaw.Basic

namespace DkLaw.D.B20170051205
open DkLaw

def law : Law :=
  ⟨"B20170051205", "/eli/lta/2017/512", "BEKH",
   "Bekendtgørelse om betaling for visse uddannelsesaktiviteter i forbindelse med lov om en aktiv beskæftigelsesindsats m.m. (betalingsbekendtgørelsen)", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 3, []⟩ .leaf))) "19" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 0⟩, ⟨"§ 3, stk. 1", "1", 1⟩, ⟨"§ 4", "1", 1⟩, ⟨"§ 4", "2", 0⟩, ⟨"§ 4", "8", 0⟩, ⟨"§ 4", "10", 0⟩, ⟨"§ 5, stk. 2", "9", 0⟩, ⟨"§ 5, stk. 2", "11", 0⟩, ⟨"§ 7, stk. 1", "6", 3⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 8, stk. 1", "4", 0⟩, ⟨"§ 8, stk. 2", "4", 0⟩, ⟨"§ 9", "5", 0⟩, ⟨"§ 10, stk. 1", "4", 0⟩, ⟨"§ 10, stk. 2", "4", 0⟩, ⟨"§ 11", "5", 0⟩, ⟨"§ 13, stk. 1", "5", 0⟩, ⟨"§ 13, stk. 1", "11", 0⟩, ⟨"§ 13, stk. 1", "17", 0⟩, ⟨"§ 13, stk. 1", "10", 0⟩, ⟨"§ 13, stk. 2", "10", 0⟩, ⟨"§ 13, stk. 2", "17", 0⟩, ⟨"§ 14, stk. 1", "16", 0⟩, ⟨"§ 14, stk. 1", "6", 3⟩, ⟨"§ 14, stk. 2", "10", 0⟩, ⟨"§ 14, stk. 2", "17", 0⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 15, stk. 1", "14", 1⟩, ⟨"§ 15, stk. 1", "14", 2⟩, ⟨"§ 16, stk. 1", "10", 0⟩, ⟨"§ 16, stk. 1", "17", 0⟩, ⟨"§ 16, stk. 2", "15", 2⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 17", "13", 0⟩, ⟨"§ 17", "14", 2⟩, ⟨"§ 17", "16", 1⟩, ⟨"§ 17", "10", 0⟩, ⟨"§ 18, stk. 2", "18", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20170051205
