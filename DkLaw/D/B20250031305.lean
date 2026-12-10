import DkLaw.Basic

namespace DkLaw.D.B20250031305
open DkLaw

def law : Law :=
  ⟨"B20250031305", "/eli/lta/2025/313", "BEKH",
   "Bekendtgørelse om gebyrer og honorarer for ydelser efter lov om fremme af energibesparelser i bygninger", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "3", 2⟩, ⟨"§ 3, stk. 4", "3", 2⟩, ⟨"§ 4", "3", 0⟩, ⟨"§ 5", "3", 2⟩, ⟨"§ 5", "3", 3⟩, ⟨"§ 5", "3", 4⟩, ⟨"§ 6", "5", 0⟩, ⟨"§ 8, stk. 1", "9", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 9", "8", 1⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 14", "3", 0⟩, ⟨"§ 14", "4", 0⟩, ⟨"§ 14", "5", 0⟩, ⟨"§ 14", "6", 0⟩, ⟨"§ 14", "9", 0⟩, ⟨"§ 14", "10", 0⟩, ⟨"§ 14", "13", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250031305
