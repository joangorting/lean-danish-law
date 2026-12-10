import DkLaw.Basic

namespace DkLaw.D.B20180023905
open DkLaw

def law : Law :=
  ⟨"B20180023905", "/eli/lta/2018/239", "BEKH",
   "Bekendtgørelse om sikkerhed for gasmateriel", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf))) "20" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node .leaf "23" ⟨"active", 1, []⟩ .leaf)) "24" ⟨"active", 1, []⟩ (.node (.node .leaf "25" ⟨"active", 1, []⟩ .leaf) "26" ⟨"active", 1, []⟩ .leaf)) "27" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "30" ⟨"active", 1, []⟩ .leaf) "31" ⟨"active", 1, []⟩ .leaf)))) "32" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "33" ⟨"active", 2, []⟩ .leaf) "34" ⟨"active", 4, []⟩ (.node .leaf "35" ⟨"active", 4, []⟩ .leaf)) "36" ⟨"active", 2, []⟩ (.node (.node .leaf "37" ⟨"active", 2, []⟩ .leaf) "38" ⟨"active", 2, []⟩ .leaf)) "39" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "40" ⟨"active", 1, []⟩ .leaf) "41" ⟨"active", 2, []⟩ (.node (.node .leaf "42" ⟨"active", 2, []⟩ .leaf) "43" ⟨"active", 2, []⟩ .leaf))) "44" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "45" ⟨"active", 1, []⟩ .leaf) "46" ⟨"active", 1, []⟩ .leaf) "47" ⟨"active", 1, []⟩ (.node (.node .leaf "48" ⟨"active", 1, []⟩ .leaf) "49" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "50" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 1", "7", 0⟩, ⟨"§ 5, stk. 1", "9", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 3", "38", 2⟩, ⟨"§ 5, stk. 3", "7", 0⟩, ⟨"§ 5, stk. 3", "32", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 7, stk. 1", "13", 0⟩, ⟨"§ 7, stk. 1", "36", 0⟩, ⟨"§ 7, stk. 1", "37", 0⟩, ⟨"§ 13", "14", 0⟩, ⟨"§ 13", "15", 0⟩, ⟨"§ 13", "16", 0⟩, ⟨"§ 18", "19", 0⟩, ⟨"§ 18", "32", 0⟩, ⟨"§ 33, stk. 1", "34", 0⟩, ⟨"§ 33, stk. 1", "38", 0⟩, ⟨"§ 33, stk. 2", "34", 0⟩, ⟨"§ 33, stk. 2", "38", 0⟩, ⟨"§ 34, stk. 3", "34", 1⟩, ⟨"§ 34, stk. 3", "34", 2⟩, ⟨"§ 34, stk. 4", "34", 1⟩, ⟨"§ 34, stk. 4", "34", 2⟩, ⟨"§ 34, stk. 4", "34", 3⟩, ⟨"§ 35, stk. 3", "35", 1⟩, ⟨"§ 35, stk. 3", "35", 2⟩, ⟨"§ 35, stk. 4", "35", 1⟩, ⟨"§ 35, stk. 4", "35", 2⟩, ⟨"§ 35, stk. 4", "35", 3⟩, ⟨"§ 37, stk. 2", "37", 1⟩, ⟨"§ 38, stk. 1", "9", 0⟩, ⟨"§ 38, stk. 1", "34", 3⟩, ⟨"§ 38, stk. 1", "35", 3⟩, ⟨"§ 38, stk. 2", "5", 1⟩, ⟨"§ 38, stk. 2", "38", 2⟩, ⟨"§ 47", "7", 0⟩, ⟨"§ 47", "17", 0⟩, ⟨"§ 47", "19", 0⟩, ⟨"§ 47", "32", 0⟩, ⟨"§ 47", "36", 0⟩, ⟨"§ 47", "38", 0⟩, ⟨"§ 50, stk. 1", "49", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20180023905
