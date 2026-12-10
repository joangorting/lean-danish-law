import DkLaw.Basic

namespace DkLaw.D.B20090114205
open DkLaw

def law : Law :=
  ⟨"B20090114205", "/eli/lta/2009/1142", "BEKH",
   "Bekendtgørelse om behandlingen af ansøgninger om udsættelse med fuldbyrdelse af idømt anstaltsanbringelse (udsættelsesbekendtgørelsen)", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 3, []⟩ .leaf)) "15" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 4, []⟩ .leaf))) "20" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node .leaf "23" ⟨"active", 1, []⟩ .leaf)) "24" ⟨"active", 2, []⟩ (.node (.node .leaf "25" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "17", 0⟩, ⟨"§ 1, stk. 1", "18", 0⟩, ⟨"§ 1, stk. 4", "17", 0⟩, ⟨"§ 1, stk. 4", "18", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4", "5", 0⟩, ⟨"§ 4", "6", 0⟩, ⟨"§ 16, stk. 1", "17", 0⟩, ⟨"§ 16, stk. 1", "18", 0⟩, ⟨"§ 16, stk. 2", "12", 0⟩, ⟨"§ 16, stk. 2", "15", 0⟩, ⟨"§ 18", "4", 0⟩, ⟨"§ 18", "7", 0⟩, ⟨"§ 19", "1", 5⟩, ⟨"§ 20, stk. 1", "24", 0⟩, ⟨"§ 22", "8", 0⟩, ⟨"§ 22", "11", 0⟩, ⟨"§ 23", "8", 0⟩, ⟨"§ 23", "11", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20090114205
