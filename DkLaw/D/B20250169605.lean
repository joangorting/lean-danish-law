import DkLaw.Basic

namespace DkLaw.D.B20250169605
open DkLaw

def law : Law :=
  ⟨"B20250169605", "/eli/lta/2025/1696", "BEKH",
   "Bekendtgørelse om obligatorisk digital selvbetjening vedrørende ansøgninger og meddelelser m.v. om sociale ydelser m.v.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 2, []⟩ .leaf) "19" ⟨"active", 3, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 3, []⟩ .leaf) "22" ⟨"active", 3, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 0⟩, ⟨"§ 1, stk. 1", "7", 0⟩, ⟨"§ 1, stk. 2", "9", 0⟩, ⟨"§ 1, stk. 3", "3", 0⟩, ⟨"§ 1, stk. 3", "15", 0⟩, ⟨"§ 1, stk. 3", "21", 0⟩, ⟨"§ 2", "1", 0⟩, ⟨"§ 4, stk. 1", "2", 0⟩, ⟨"§ 4, stk. 1", "1", 1⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 1", "4", 1⟩, ⟨"§ 5, stk. 1", "4", 2⟩, ⟨"§ 5, stk. 2", "4", 0⟩, ⟨"§ 5, stk. 3", "4", 0⟩, ⟨"§ 5, stk. 3", "4", 2⟩, ⟨"§ 6", "4", 0⟩, ⟨"§ 7", "1", 1⟩, ⟨"§ 7", "4", 0⟩, ⟨"§ 8, stk. 1", "4", 0⟩, ⟨"§ 8, stk. 2", "4", 0⟩, ⟨"§ 8, stk. 3", "4", 0⟩, ⟨"§ 8, stk. 4", "8", 1⟩, ⟨"§ 9, stk. 1", "2", 0⟩, ⟨"§ 9, stk. 1", "1", 2⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 10, stk. 1", "9", 0⟩, ⟨"§ 10, stk. 1", "9", 1⟩, ⟨"§ 10, stk. 1", "9", 2⟩, ⟨"§ 10, stk. 2", "9", 0⟩, ⟨"§ 10, stk. 3", "9", 0⟩, ⟨"§ 11", "9", 0⟩, ⟨"§ 11", "12", 0⟩, ⟨"§ 12", "4", 0⟩, ⟨"§ 13", "4", 1⟩, ⟨"§ 13", "9", 0⟩, ⟨"§ 14, stk. 1", "9", 0⟩, ⟨"§ 14, stk. 2", "9", 0⟩, ⟨"§ 14, stk. 3", "14", 1⟩, ⟨"§ 15, stk. 1", "2", 0⟩, ⟨"§ 15, stk. 1", "1", 2⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 16, stk. 1", "15", 0⟩, ⟨"§ 16, stk. 1", "9", 1⟩, ⟨"§ 16, stk. 1", "15", 2⟩, ⟨"§ 16, stk. 2", "15", 0⟩, ⟨"§ 16, stk. 3", "15", 2⟩, ⟨"§ 17", "15", 0⟩, ⟨"§ 17", "1", 2⟩, ⟨"§ 18, stk. 1", "1", 2⟩, ⟨"§ 18, stk. 1", "18", 1⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 19, stk. 1", "18", 0⟩, ⟨"§ 19, stk. 1", "18", 1⟩, ⟨"§ 19, stk. 1", "18", 2⟩, ⟨"§ 19, stk. 2", "18", 0⟩, ⟨"§ 19, stk. 3", "18", 2⟩, ⟨"§ 20", "18", 0⟩, ⟨"§ 20", "1", 2⟩, ⟨"§ 21, stk. 1", "15", 0⟩, ⟨"§ 21, stk. 1", "18", 0⟩, ⟨"§ 21, stk. 2", "15", 0⟩, ⟨"§ 21, stk. 2", "18", 0⟩, ⟨"§ 21, stk. 2", "18", 1⟩, ⟨"§ 21, stk. 3", "1", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250169605
