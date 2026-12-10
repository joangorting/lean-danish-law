import DkLaw.Basic

namespace DkLaw.D.B20250181305
open DkLaw

def law : Law :=
  ⟨"B20250181305", "/eli/lta/2025/1813", "BEKH",
   "Bekendtgørelse om folkekirkens kirkebygninger og kirkegårde", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 3, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node (.node .leaf "18" ⟨"active", 2, []⟩ .leaf) "19" ⟨"active", 4, []⟩ .leaf))) "2" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "23" ⟨"active", 4, []⟩ .leaf) "24" ⟨"active", 2, []⟩ .leaf)) "25" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "26" ⟨"active", 3, []⟩ .leaf) "27" ⟨"active", 3, []⟩ .leaf) "28" ⟨"active", 2, []⟩ (.node (.node .leaf "29" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)))) "30" ⟨"active", 3, []⟩ (.node (.node (.node (.node (.node .leaf "31" ⟨"active", 4, []⟩ .leaf) "32" ⟨"active", 1, []⟩ .leaf) "33" ⟨"active", 1, []⟩ (.node (.node .leaf "34" ⟨"active", 1, []⟩ .leaf) "35" ⟨"active", 1, []⟩ .leaf)) "36" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "37" ⟨"active", 3, []⟩ .leaf) "38" ⟨"active", 1, []⟩ .leaf) "39" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "40" ⟨"active", 2, []⟩ .leaf))) "41" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "42" ⟨"active", 2, []⟩ .leaf) "43" ⟨"active", 3, []⟩ .leaf) "44" ⟨"active", 2, []⟩ (.node (.node .leaf "45" ⟨"active", 1, []⟩ .leaf) "46" ⟨"active", 4, []⟩ .leaf)) "47" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5", "4", 0⟩, ⟨"§ 13, stk. 1", "15", 0⟩, ⟨"§ 13, stk. 1", "16", 1⟩, ⟨"§ 13, stk. 1", "16", 2⟩, ⟨"§ 13, stk. 1", "19", 2⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 16, stk. 3", "16", 2⟩, ⟨"§ 26, stk. 1", "31", 1⟩, ⟨"§ 27, stk. 3", "31", 1⟩, ⟨"§ 30, stk. 3", "30", 1⟩, ⟨"§ 30, stk. 3", "30", 2⟩, ⟨"§ 39", "35", 0⟩, ⟨"§ 44, stk. 1", "42", 1⟩, ⟨"§ 46, stk. 1", "14", 0⟩, ⟨"§ 46, stk. 1", "20", 0⟩, ⟨"§ 46, stk. 1", "23", 4⟩, ⟨"§ 46, stk. 1", "24", 1⟩, ⟨"§ 46, stk. 1", "25", 2⟩, ⟨"§ 46, stk. 3", "25", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250181305
