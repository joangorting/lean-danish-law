import DkLaw.Basic

namespace DkLaw.D.B20260021305
open DkLaw

def law : Law :=
  ⟨"B20260021305", "/eli/lta/2026/213", "BEKH",
   "Bekendtgørelse om tilskud til energibesparelser, energieffektiviseringer og CO2-reduktioner i erhvervsvirksomheder", "Erhvervspuljebekendtgørelsen",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 6, []⟩ .leaf) "11" ⟨"active", 5, []⟩ (.node .leaf "12" ⟨"active", 5, []⟩ .leaf)) "13" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 7, []⟩ .leaf) "16" ⟨"active", 6, []⟩ (.node .leaf "17" ⟨"active", 11, []⟩ .leaf))) "18" ⟨"active", 10, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 5, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 3, []⟩ (.node .leaf "21" ⟨"active", 4, []⟩ .leaf)) "22" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "23" ⟨"active", 4, []⟩ .leaf) "24" ⟨"active", 4, []⟩ .leaf) "25" ⟨"active", 3, []⟩ (.node .leaf "26" ⟨"active", 1, []⟩ .leaf)))) "27" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "30" ⟨"active", 2, []⟩ .leaf)) "31" ⟨"active", 6, []⟩ (.node (.node (.node .leaf "32" ⟨"active", 1, []⟩ .leaf) "33" ⟨"active", 1, []⟩ .leaf) "34" ⟨"active", 1, []⟩ (.node .leaf "35" ⟨"active", 2, []⟩ .leaf))) "36" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "37" ⟨"active", 3, []⟩ .leaf) "38" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 5, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4", "5", 0⟩, ⟨"§ 4", "6", 0⟩, ⟨"§ 5, stk. 2", "18", 9⟩, ⟨"§ 5, stk. 2", "5", 5⟩, ⟨"§ 5, stk. 3", "5", 5⟩, ⟨"§ 5, stk. 5", "5", 1⟩, ⟨"§ 5, stk. 5", "5", 2⟩, ⟨"§ 5, stk. 5", "5", 3⟩, ⟨"§ 5, stk. 5", "5", 4⟩, ⟨"§ 6", "18", 8⟩, ⟨"§ 7, stk. 2", "31", 2⟩, ⟨"§ 9, stk. 1", "10", 0⟩, ⟨"§ 9, stk. 1", "11", 0⟩, ⟨"§ 9, stk. 2", "10", 0⟩, ⟨"§ 9, stk. 2", "11", 0⟩, ⟨"§ 12, stk. 3", "3", 0⟩, ⟨"§ 12, stk. 3", "21", 3⟩, ⟨"§ 15, stk. 5", "18", 0⟩, ⟨"§ 15, stk. 6", "15", 2⟩, ⟨"§ 15, stk. 6", "15", 3⟩, ⟨"§ 17, stk. 1", "17", 2⟩, ⟨"§ 17, stk. 1", "17", 3⟩, ⟨"§ 17, stk. 1", "17", 4⟩, ⟨"§ 17, stk. 1", "17", 5⟩, ⟨"§ 17, stk. 1", "17", 6⟩, ⟨"§ 17, stk. 1", "17", 7⟩, ⟨"§ 17, stk. 1", "17", 8⟩, ⟨"§ 18, stk. 1", "18", 2⟩, ⟨"§ 18, stk. 1", "18", 3⟩, ⟨"§ 18, stk. 1", "18", 4⟩, ⟨"§ 18, stk. 1", "18", 5⟩, ⟨"§ 18, stk. 1", "18", 6⟩, ⟨"§ 18, stk. 1", "18", 7⟩, ⟨"§ 18, stk. 1", "18", 8⟩, ⟨"§ 18, stk. 1", "18", 9⟩, ⟨"§ 18, stk. 8", "6", 0⟩, ⟨"§ 18, stk. 9", "5", 2⟩, ⟨"§ 27", "24", 0⟩, ⟨"§ 27", "26", 0⟩, ⟨"§ 30, stk. 1", "14", 0⟩, ⟨"§ 32", "35", 0⟩, ⟨"§ 34", "3", 0⟩, ⟨"§ 34", "35", 0⟩, ⟨"§ 36, stk. 1", "35", 0⟩, ⟨"§ 36, stk. 4", "35", 1⟩, ⟨"§ 37, stk. 1", "21", 1⟩, ⟨"§ 37, stk. 1", "31", 0⟩, ⟨"§ 37, stk. 1", "28", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260021305
