import DkLaw.Basic

namespace DkLaw.D.B20150155305
open DkLaw

def law : Law :=
  ⟨"B20150155305", "/eli/lta/2015/1553", "BEKH",
   "Bekendtgørelse om beskyttelse af pelsdyr", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 4, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 3, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf))) "20" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node .leaf "23" ⟨"active", 1, []⟩ .leaf)) "24" ⟨"active", 4, []⟩ (.node (.node .leaf "25" ⟨"active", 2, []⟩ .leaf) "26" ⟨"active", 3, []⟩ .leaf)) "27" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node (.node .leaf "30" ⟨"active", 1, []⟩ .leaf) "31" ⟨"active", 4, []⟩ .leaf)))) "32" ⟨"active", 4, []⟩ (.node (.node (.node (.node (.node .leaf "33" ⟨"active", 2, []⟩ .leaf) "34" ⟨"active", 4, []⟩ (.node .leaf "35" ⟨"active", 1, []⟩ .leaf)) "36" ⟨"active", 1, []⟩ (.node (.node .leaf "37" ⟨"active", 1, []⟩ .leaf) "38" ⟨"active", 1, []⟩ .leaf)) "39" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "40" ⟨"active", 1, []⟩ .leaf) "41" ⟨"active", 2, []⟩ (.node (.node .leaf "42" ⟨"active", 1, []⟩ .leaf) "43" ⟨"active", 2, []⟩ .leaf))) "44" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "45" ⟨"active", 1, []⟩ .leaf) "46" ⟨"active", 2, []⟩ .leaf) "47" ⟨"active", 3, []⟩ (.node (.node .leaf "48" ⟨"active", 1, []⟩ .leaf) "49" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "50" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 24, stk. 3", "26", 1⟩, ⟨"§ 24, stk. 3", "26", 3⟩, ⟨"§ 26, stk. 3", "26", 1⟩, ⟨"§ 31, stk. 2", "31", 1⟩, ⟨"§ 31, stk. 3", "31", 1⟩, ⟨"§ 31, stk. 4", "31", 1⟩, ⟨"§ 34, stk. 1", "32", 1⟩, ⟨"§ 47, stk. 3", "47", 1⟩, ⟨"§ 49, stk. 1", "2", 0⟩, ⟨"§ 49, stk. 1", "47", 0⟩, ⟨"§ 49, stk. 1", "48", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20150155305
