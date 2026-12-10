import DkLaw.Basic

namespace DkLaw.D.B20190012705
open DkLaw

def law : Law :=
  ⟨"B20190012705", "/eli/lta/2019/127", "BEKH",
   "Bekendtgørelse om optagelse på valglisten til Europa-Parlamentsvalg i Danmark af statsborgere i en af de øvrige medlemsstater i Den Europæiske Union, der er bopælsregistreret i CPR", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 3, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 3, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 8, []⟩ .leaf) "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 0⟩, ⟨"§ 1, stk. 1", "8", 0⟩, ⟨"§ 1, stk. 2", "2", 0⟩, ⟨"§ 1, stk. 2", "8", 0⟩, ⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 1, stk. 4", "1", 1⟩, ⟨"§ 4, stk. 2", "1", 1⟩, ⟨"§ 4, stk. 3", "1", 2⟩, ⟨"§ 5", "4", 0⟩, ⟨"§ 7, stk. 1", "8", 2⟩, ⟨"§ 7, stk. 1", "8", 3⟩, ⟨"§ 8, stk. 1", "6", 1⟩, ⟨"§ 8, stk. 1", "7", 0⟩, ⟨"§ 8, stk. 2", "7", 1⟩, ⟨"§ 8, stk. 3", "7", 1⟩, ⟨"§ 9, stk. 1", "4", 0⟩, ⟨"§ 9, stk. 1", "5", 0⟩, ⟨"§ 9, stk. 1", "1", 1⟩, ⟨"§ 9, stk. 1", "1", 3⟩, ⟨"§ 9, stk. 1", "1", 2⟩, ⟨"§ 9, stk. 1", "1", 4⟩, ⟨"§ 9, stk. 1", "6", 1⟩, ⟨"§ 9, stk. 1", "7", 0⟩, ⟨"§ 9, stk. 3", "8", 1⟩, ⟨"§ 9, stk. 3", "9", 2⟩, ⟨"§ 9, stk. 4", "18", 0⟩, ⟨"§ 11, stk. 1", "1", 0⟩, ⟨"§ 11, stk. 1", "8", 0⟩, ⟨"§ 13, stk. 1", "11", 0⟩, ⟨"§ 13, stk. 1", "13", 2⟩, ⟨"§ 13, stk. 2", "19", 1⟩, ⟨"§ 13, stk. 2", "19", 2⟩, ⟨"§ 13, stk. 2", "14", 0⟩, ⟨"§ 13, stk. 3", "13", 2⟩, ⟨"§ 14", "15", 0⟩, ⟨"§ 14", "17", 0⟩, ⟨"§ 14", "18", 0⟩, ⟨"§ 19, stk. 3", "19", 2⟩, ⟨"§ 20, stk. 1", "20", 2⟩, ⟨"§ 20, stk. 2", "6", 1⟩, ⟨"§ 20, stk. 3", "20", 7⟩, ⟨"§ 20, stk. 4", "20", 1⟩, ⟨"§ 20, stk. 5", "20", 3⟩, ⟨"§ 20, stk. 6", "1", 2⟩, ⟨"§ 20, stk. 6", "20", 7⟩, ⟨"§ 21, stk. 1", "19", 2⟩, ⟨"§ 21, stk. 2", "21", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190012705
