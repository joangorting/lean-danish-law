import DkLaw.Basic

namespace DkLaw.D.B20250132305
open DkLaw

def law : Law :=
  ⟨"B20250132305", "/eli/lta/2025/1323", "BEKH",
   "Bekendtgørelse om systemrevisionens gennemførelse i operatører af finansiel digital infrastruktur m.fl.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 4, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 3, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 3, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf)) "19" ⟨"active", 3, []⟩ (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf))) "21" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node .leaf "24" ⟨"active", 1, []⟩ .leaf)) "25" ⟨"active", 2, []⟩ (.node (.node .leaf "26" ⟨"active", 2, []⟩ .leaf) "27" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 2, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 5, []⟩ (.node (.node .leaf "8" ⟨"active", 9, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 1", "4", 0⟩, ⟨"§ 3, stk. 1", "8", 0⟩, ⟨"§ 4, stk. 1", "2", 1⟩, ⟨"§ 5, stk. 2", "8", 0⟩, ⟨"§ 6", "10", 0⟩, ⟨"§ 6", "16", 0⟩, ⟨"§ 6", "11", 1⟩, ⟨"§ 6", "5", 2⟩, ⟨"§ 6", "15", 0⟩, ⟨"§ 7, stk. 2", "8", 0⟩, ⟨"§ 7, stk. 3", "15", 0⟩, ⟨"§ 7, stk. 4", "8", 0⟩, ⟨"§ 7, stk. 4", "21", 0⟩, ⟨"§ 7, stk. 5", "7", 1⟩, ⟨"§ 7, stk. 5", "7", 2⟩, ⟨"§ 7, stk. 5", "7", 3⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 8, stk. 4", "8", 1⟩, ⟨"§ 8, stk. 5", "8", 1⟩, ⟨"§ 8, stk. 8", "9", 0⟩, ⟨"§ 8, stk. 8", "8", 1⟩, ⟨"§ 8, stk. 9", "8", 1⟩, ⟨"§ 9, stk. 1", "10", 0⟩, ⟨"§ 9, stk. 1", "16", 0⟩, ⟨"§ 11, stk. 4", "12", 0⟩, ⟨"§ 11, stk. 4", "13", 0⟩, ⟨"§ 12, stk. 2", "11", 2⟩, ⟨"§ 14, stk. 1", "17", 0⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 17, stk. 2", "14", 2⟩, ⟨"§ 17, stk. 3", "9", 0⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 21, stk. 2", "8", 0⟩, ⟨"§ 21, stk. 2", "21", 1⟩, ⟨"§ 21, stk. 3", "8", 1⟩, ⟨"§ 25, stk. 1", "3", 1⟩, ⟨"§ 25, stk. 1", "3", 2⟩, ⟨"§ 25, stk. 1", "3", 3⟩, ⟨"§ 25, stk. 1", "4", 0⟩, ⟨"§ 25, stk. 1", "7", 4⟩, ⟨"§ 25, stk. 1", "8", 0⟩, ⟨"§ 25, stk. 1", "9", 0⟩, ⟨"§ 25, stk. 1", "10", 2⟩, ⟨"§ 25, stk. 1", "11", 1⟩, ⟨"§ 25, stk. 1", "11", 2⟩, ⟨"§ 25, stk. 1", "11", 4⟩, ⟨"§ 25, stk. 1", "12", 0⟩, ⟨"§ 25, stk. 1", "17", 0⟩, ⟨"§ 25, stk. 1", "21", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250132305
