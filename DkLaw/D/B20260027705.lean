import DkLaw.Basic

namespace DkLaw.D.B20260027705
open DkLaw

def law : Law :=
  ⟨"B20260027705", "/eli/lta/2026/277", "BEKH",
   "Bekendtgørelse om tilskud til sundhedsydelser uden for sygehusvæsenet købt i eller leveret fra andre EU/EØS-lande", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 4, []⟩ .leaf) "16" ⟨"active", 4, []⟩ .leaf) "17" ⟨"active", 6, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf))) "19" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 2", "3", 0⟩, ⟨"§ 2", "4", 0⟩, ⟨"§ 4", "18", 0⟩, ⟨"§ 4", "5", 0⟩, ⟨"§ 5", "4", 0⟩, ⟨"§ 6", "1", 2⟩, ⟨"§ 6", "14", 0⟩, ⟨"§ 6", "15", 0⟩, ⟨"§ 7", "1", 2⟩, ⟨"§ 8, stk. 1", "1", 2⟩, ⟨"§ 8, stk. 2", "1", 2⟩, ⟨"§ 13", "14", 0⟩, ⟨"§ 13", "15", 0⟩, ⟨"§ 14, stk. 1", "1", 2⟩, ⟨"§ 14, stk. 1", "4", 0⟩, ⟨"§ 14, stk. 2", "1", 2⟩, ⟨"§ 14, stk. 2", "4", 0⟩, ⟨"§ 14, stk. 3", "4", 0⟩, ⟨"§ 14, stk. 4", "4", 0⟩, ⟨"§ 14, stk. 4", "14", 3⟩, ⟨"§ 14, stk. 5", "4", 0⟩, ⟨"§ 15, stk. 1", "1", 2⟩, ⟨"§ 15, stk. 1", "4", 0⟩, ⟨"§ 15, stk. 2", "4", 0⟩, ⟨"§ 15, stk. 3", "4", 0⟩, ⟨"§ 15, stk. 3", "15", 2⟩, ⟨"§ 15, stk. 4", "4", 0⟩, ⟨"§ 16, stk. 2", "16", 4⟩, ⟨"§ 16, stk. 3", "1", 0⟩, ⟨"§ 17, stk. 1", "1", 2⟩, ⟨"§ 17, stk. 1", "9", 0⟩, ⟨"§ 17, stk. 2", "4", 0⟩, ⟨"§ 17, stk. 3", "4", 0⟩, ⟨"§ 17, stk. 4", "4", 0⟩, ⟨"§ 19, stk. 2", "1", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260027705
