import DkLaw.Basic

namespace DkLaw.D.B20240031805
open DkLaw

def law : Law :=
  ⟨"B20240031805", "/eli/lta/2024/318", "BEKH",
   "Bekendtgørelse for Grønland om Rigsombudsmandens behandling af sager om faderskab og medmoderskab", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 3, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "23" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "20", 0⟩, ⟨"§ 2, stk. 2", "5", 0⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 3, stk. 1", "20", 0⟩, ⟨"§ 3, stk. 2", "5", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 1", "20", 0⟩, ⟨"§ 4, stk. 2", "5", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 3", "20", 0⟩, ⟨"§ 5", "2", 1⟩, ⟨"§ 5", "3", 1⟩, ⟨"§ 5", "4", 1⟩, ⟨"§ 10, stk. 1", "20", 0⟩, ⟨"§ 10, stk. 1", "5", 0⟩, ⟨"§ 11, stk. 1", "20", 0⟩, ⟨"§ 11, stk. 2", "4", 3⟩, ⟨"§ 13, stk. 1", "20", 0⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 17", "2", 0⟩, ⟨"§ 17", "5", 0⟩, ⟨"§ 17", "6", 1⟩, ⟨"§ 17", "6", 3⟩, ⟨"§ 17", "7", 0⟩, ⟨"§ 17", "16", 0⟩, ⟨"§ 17", "18", 0⟩, ⟨"§ 17", "21", 0⟩, ⟨"§ 19, stk. 3", "19", 0⟩, ⟨"§ 19, stk. 3", "19", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240031805
