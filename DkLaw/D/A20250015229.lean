import DkLaw.Basic

namespace DkLaw.D.A20250015229
open DkLaw

def law : Law :=
  ⟨"A20250015229", "/eli/lta/2025/152", "LBKH",
   "Bekendtgørelse af lov om Danmarks Forsknings- og Innovationspolitiske Råd og Danmarks Frie Forskningsfond", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 4, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 4, []⟩ .leaf) "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 3, []⟩ (.node (.node .leaf "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf))) "20" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 4, []⟩ .leaf) "22" ⟨"active", 4, []⟩ (.node .leaf "23" ⟨"active", 4, []⟩ .leaf)) "24" ⟨"active", 2, []⟩ (.node (.node .leaf "25" ⟨"active", 3, []⟩ .leaf) "26" ⟨"active", 1, []⟩ .leaf)) "27" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "28" ⟨"active", 3, []⟩ .leaf) "29" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "30" ⟨"active", 1, []⟩ .leaf) "31" ⟨"active", 2, []⟩ .leaf)))) "32" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "33" ⟨"active", 3, []⟩ .leaf) "34" ⟨"active", 1, []⟩ (.node .leaf "35" ⟨"active", 3, []⟩ .leaf)) "36" ⟨"active", 9, []⟩ (.node (.node .leaf "37" ⟨"active", 1, []⟩ .leaf) "38" ⟨"active", 1, []⟩ .leaf)) "39" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 4, []⟩ .leaf) "40" ⟨"active", 1, []⟩ .leaf) "41" ⟨"active", 1, []⟩ (.node (.node .leaf "42" ⟨"active", 1, []⟩ .leaf) "43" ⟨"active", 1, []⟩ .leaf))) "44" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "45" ⟨"active", 1, []⟩ .leaf) "46" ⟨"active", 1, []⟩ .leaf) "47" ⟨"active", 1, []⟩ (.node (.node .leaf "48" ⟨"active", 1, []⟩ .leaf) "49" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "50" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 4", "4", 2⟩, ⟨"§ 4, stk. 4", "4", 3⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 21, stk. 1", "13", 1⟩, ⟨"§ 21, stk. 1", "16", 0⟩, ⟨"§ 21, stk. 3", "21", 1⟩, ⟨"§ 21, stk. 4", "14", 0⟩, ⟨"§ 22, stk. 2", "21", 1⟩, ⟨"§ 22, stk. 3", "22", 2⟩, ⟨"§ 22, stk. 4", "21", 4⟩, ⟨"§ 23, stk. 1", "21", 1⟩, ⟨"§ 24, stk. 1", "21", 1⟩, ⟨"§ 24, stk. 2", "24", 1⟩, ⟨"§ 25, stk. 1", "21", 4⟩, ⟨"§ 28, stk. 1", "13", 1⟩, ⟨"§ 28, stk. 1", "14", 0⟩, ⟨"§ 29", "15", 2⟩, ⟨"§ 31, stk. 2", "31", 1⟩, ⟨"§ 32, stk. 1", "31", 0⟩, ⟨"§ 33, stk. 1", "13", 1⟩, ⟨"§ 33, stk. 1", "14", 0⟩, ⟨"§ 33, stk. 1", "31", 0⟩, ⟨"§ 35, stk. 2", "35", 1⟩, ⟨"§ 35, stk. 3", "35", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20250015229
