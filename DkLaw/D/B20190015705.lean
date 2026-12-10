import DkLaw.Basic

namespace DkLaw.D.B20190015705
open DkLaw

def law : Law :=
  ⟨"B20190015705", "/eli/lta/2019/157", "BEKH",
   "Bekendtgørelse om optagelse på valglisten til Europa-Parlamentsvalg i Danmark af statsborgere i en af de øvrige medlemsstater i Den Europæiske Union, der lovligt har bopæl i Danmark uden at være bopæl", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 5, []⟩ .leaf) "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 3, []⟩ (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 5, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 7, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 0⟩, ⟨"§ 1, stk. 1", "6", 0⟩, ⟨"§ 1, stk. 2", "2", 0⟩, ⟨"§ 1, stk. 2", "6", 0⟩, ⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 1, stk. 4", "1", 1⟩, ⟨"§ 4, stk. 2", "1", 1⟩, ⟨"§ 4, stk. 3", "1", 2⟩, ⟨"§ 6, stk. 1", "9", 5⟩, ⟨"§ 6, stk. 1", "9", 6⟩, ⟨"§ 6, stk. 5", "6", 1⟩, ⟨"§ 7", "4", 0⟩, ⟨"§ 7", "1", 1⟩, ⟨"§ 7", "1", 3⟩, ⟨"§ 7", "1", 2⟩, ⟨"§ 7", "1", 4⟩, ⟨"§ 7", "5", 1⟩, ⟨"§ 7", "6", 0⟩, ⟨"§ 7", "6", 1⟩, ⟨"§ 8, stk. 1", "4", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 9, stk. 1", "5", 1⟩, ⟨"§ 9, stk. 1", "6", 0⟩, ⟨"§ 9, stk. 1", "10", 0⟩, ⟨"§ 9, stk. 4", "9", 1⟩, ⟨"§ 9, stk. 4", "9", 2⟩, ⟨"§ 9, stk. 5", "6", 1⟩, ⟨"§ 9, stk. 6", "6", 1⟩, ⟨"§ 9, stk. 7", "6", 1⟩, ⟨"§ 10, stk. 1", "6", 0⟩, ⟨"§ 10, stk. 1", "9", 5⟩, ⟨"§ 10, stk. 1", "9", 6⟩, ⟨"§ 10, stk. 1", "9", 7⟩, ⟨"§ 10, stk. 2", "9", 1⟩, ⟨"§ 10, stk. 2", "9", 2⟩, ⟨"§ 10, stk. 2", "9", 3⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 11", "13", 0⟩, ⟨"§ 13, stk. 1", "1", 0⟩, ⟨"§ 13, stk. 1", "6", 0⟩, ⟨"§ 14, stk. 1", "13", 0⟩, ⟨"§ 14, stk. 1", "14", 2⟩, ⟨"§ 14, stk. 2", "15", 1⟩, ⟨"§ 14, stk. 2", "15", 2⟩, ⟨"§ 14, stk. 2", "16", 1⟩, ⟨"§ 14, stk. 2", "15", 4⟩, ⟨"§ 14, stk. 2", "21", 0⟩, ⟨"§ 14, stk. 3", "14", 2⟩, ⟨"§ 15, stk. 3", "15", 2⟩, ⟨"§ 15, stk. 5", "1", 0⟩, ⟨"§ 15, stk. 5", "6", 0⟩, ⟨"§ 16, stk. 1", "14", 0⟩, ⟨"§ 16, stk. 1", "1", 0⟩, ⟨"§ 16, stk. 1", "6", 0⟩, ⟨"§ 16, stk. 3", "16", 1⟩, ⟨"§ 16, stk. 3", "16", 2⟩, ⟨"§ 17, stk. 2", "13", 0⟩, ⟨"§ 17, stk. 3", "15", 0⟩, ⟨"§ 17, stk. 3", "16", 0⟩, ⟨"§ 19", "17", 0⟩, ⟨"§ 20", "13", 0⟩, ⟨"§ 20", "1", 0⟩, ⟨"§ 20", "6", 0⟩, ⟨"§ 21", "13", 0⟩, ⟨"§ 21", "20", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190015705
