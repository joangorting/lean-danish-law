import DkLaw.Basic

namespace DkLaw.D.B20210244805
open DkLaw

def law : Law :=
  ⟨"B20210244805", "/eli/lta/2021/2448", "BEKH",
   "Bekendtgørelse om landsplandirektiv 2021 for udlæg og omplacering af sommerhusområder i kystnærhedszonen", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 2, []⟩ .leaf)) "15" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf))) "20" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 4, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node .leaf "23" ⟨"active", 3, []⟩ .leaf)) "24" ⟨"active", 6, []⟩ (.node (.node .leaf "25" ⟨"active", 3, []⟩ .leaf) "26" ⟨"active", 1, []⟩ .leaf)) "27" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "28" ⟨"active", 2, []⟩ .leaf) "29" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "30" ⟨"active", 4, []⟩ .leaf) "31" ⟨"active", 2, []⟩ .leaf)))) "32" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "33" ⟨"active", 2, []⟩ .leaf) "34" ⟨"active", 3, []⟩ (.node .leaf "35" ⟨"active", 1, []⟩ .leaf)) "36" ⟨"active", 3, []⟩ (.node (.node .leaf "37" ⟨"active", 1, []⟩ .leaf) "38" ⟨"active", 3, []⟩ .leaf)) "39" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "40" ⟨"active", 2, []⟩ .leaf) "41" ⟨"active", 3, []⟩ (.node (.node .leaf "42" ⟨"active", 1, []⟩ .leaf) "43" ⟨"active", 3, []⟩ .leaf))) "44" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "45" ⟨"active", 1, []⟩ .leaf) "46" ⟨"active", 1, []⟩ .leaf) "47" ⟨"active", 1, []⟩ (.node (.node .leaf "48" ⟨"active", 1, []⟩ .leaf) "49" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "50" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "4", 2⟩, ⟨"§ 4, stk. 2", "5", 2⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 7, stk. 1", "4", 1⟩, ⟨"§ 8", "4", 0⟩, ⟨"§ 10", "8", 0⟩, ⟨"§ 17", "46", 0⟩, ⟨"§ 18", "50", 0⟩, ⟨"§ 19", "50", 0⟩, ⟨"§ 20", "50", 0⟩, ⟨"§ 21, stk. 4", "22", 0⟩, ⟨"§ 24, stk. 6", "26", 0⟩, ⟨"§ 27", "47", 0⟩, ⟨"§ 32", "50", 0⟩, ⟨"§ 35", "50", 0⟩, ⟨"§ 36, stk. 3", "37", 0⟩, ⟨"§ 38, stk. 3", "39", 0⟩, ⟨"§ 42", "48", 0⟩, ⟨"§ 44", "49", 0⟩, ⟨"§ 46", "17", 0⟩, ⟨"§ 47", "27", 0⟩, ⟨"§ 48", "42", 0⟩, ⟨"§ 49", "44", 0⟩, ⟨"§ 50", "18", 0⟩, ⟨"§ 50", "20", 0⟩, ⟨"§ 50", "32", 0⟩, ⟨"§ 50", "35", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210244805
