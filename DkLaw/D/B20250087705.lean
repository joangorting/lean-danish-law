import DkLaw.Basic

namespace DkLaw.D.B20250087705
open DkLaw

def law : Law :=
  ⟨"B20250087705", "/eli/lta/2025/877", "BEKH",
   "Bekendtgørelse om forretningsorden for bestyrelsen for Finanstilsynet", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 3, []⟩ .leaf)) "14" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 5, []⟩ .leaf) "19" ⟨"active", 6, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 3, []⟩ .leaf) "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 4, []⟩ (.node (.node .leaf "23" ⟨"active", 2, []⟩ .leaf) "24" ⟨"active", 5, []⟩ .leaf)) "25" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "26" ⟨"active", 2, []⟩ .leaf) "27" ⟨"active", 3, []⟩ .leaf) "28" ⟨"active", 3, []⟩ (.node .leaf "29" ⟨"active", 6, []⟩ .leaf)))) "3" ⟨"active", 3, []⟩ (.node (.node (.node (.node (.node .leaf "30" ⟨"active", 1, []⟩ .leaf) "31" ⟨"active", 2, []⟩ .leaf) "32" ⟨"active", 1, []⟩ (.node (.node .leaf "33" ⟨"active", 5, []⟩ .leaf) "34" ⟨"active", 3, []⟩ .leaf)) "35" ⟨"active", 6, []⟩ (.node (.node (.node .leaf "36" ⟨"active", 6, []⟩ .leaf) "37" ⟨"active", 2, []⟩ .leaf) "38" ⟨"active", 2, []⟩ (.node .leaf "39" ⟨"active", 1, []⟩ .leaf))) "4" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "40" ⟨"active", 2, []⟩ .leaf) "41" ⟨"active", 1, []⟩ .leaf) "42" ⟨"active", 2, []⟩ (.node (.node .leaf "43" ⟨"active", 2, []⟩ .leaf) "44" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 14, stk. 1", "5", 1⟩, ⟨"§ 14, stk. 2", "5", 0⟩, ⟨"§ 14, stk. 3", "5", 1⟩, ⟨"§ 20, stk. 3", "20", 2⟩, ⟨"§ 22, stk. 3", "22", 1⟩, ⟨"§ 22, stk. 3", "22", 2⟩, ⟨"§ 22, stk. 4", "22", 1⟩, ⟨"§ 22, stk. 4", "22", 2⟩, ⟨"§ 27, stk. 2", "28", 2⟩, ⟨"§ 28, stk. 3", "28", 1⟩, ⟨"§ 33, stk. 1", "5", 1⟩, ⟨"§ 33, stk. 2", "34", 0⟩, ⟨"§ 35, stk. 4", "33", 1⟩, ⟨"§ 35, stk. 6", "35", 3⟩, ⟨"§ 36, stk. 6", "29", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250087705
