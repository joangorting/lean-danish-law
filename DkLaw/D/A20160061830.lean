import DkLaw.Basic

namespace DkLaw.D.A20160061830
open DkLaw

def law : Law :=
  ⟨"A20160061830", "/eli/lta/2016/618", "LOVH",
   "Lov om fremtidsfuldmagter", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "17" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node .leaf "20" ⟨"active", 2, []⟩ .leaf)) "21" ⟨"active", 4, []⟩ (.node (.node .leaf "22" ⟨"active", 3, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node .leaf "24" ⟨"active", 3, []⟩ .leaf)))) "25" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "26" ⟨"active", 1, []⟩ .leaf) "27" ⟨"active", 3, []⟩ .leaf) "28" ⟨"active", 3, []⟩ (.node .leaf "29" ⟨"active", 2, []⟩ .leaf)) "3" ⟨"active", 4, []⟩ (.node (.node .leaf "30" ⟨"active", 1, []⟩ .leaf) "31" ⟨"active", 1, []⟩ (.node .leaf "32" ⟨"active", 1, []⟩ .leaf))) "33" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "34" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 4, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "2", 1⟩, ⟨"§ 2, stk. 2", "7", 2⟩, ⟨"§ 2, stk. 2", "7", 3⟩, ⟨"§ 2, stk. 2", "13", 0⟩, ⟨"§ 2, stk. 2", "25", 0⟩, ⟨"§ 2, stk. 2", "26", 0⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 3, stk. 4", "3", 1⟩, ⟨"§ 4, stk. 4", "3", 0⟩, ⟨"§ 4, stk. 4", "5", 0⟩, ⟨"§ 4, stk. 4", "8", 0⟩, ⟨"§ 5, stk. 1", "4", 1⟩, ⟨"§ 5, stk. 1", "1", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 3", "4", 2⟩, ⟨"§ 5, stk. 3", "4", 3⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 7, stk. 1", "1", 0⟩, ⟨"§ 11, stk. 1", "9", 0⟩, ⟨"§ 11, stk. 1", "10", 0⟩, ⟨"§ 11, stk. 2", "9", 0⟩, ⟨"§ 11, stk. 2", "10", 0⟩, ⟨"§ 11, stk. 2", "7", 2⟩, ⟨"§ 11, stk. 2", "7", 3⟩, ⟨"§ 11, stk. 2", "13", 0⟩, ⟨"§ 11, stk. 2", "25", 0⟩, ⟨"§ 11, stk. 2", "26", 0⟩, ⟨"§ 21, stk. 4", "6", 2⟩, ⟨"§ 21, stk. 4", "6", 3⟩, ⟨"§ 22, stk. 1", "1", 0⟩, ⟨"§ 22, stk. 1", "22", 2⟩, ⟨"§ 22, stk. 1", "22", 3⟩, ⟨"§ 22, stk. 2", "3", 0⟩, ⟨"§ 22, stk. 3", "21", 4⟩, ⟨"§ 23", "2", 3⟩, ⟨"§ 24, stk. 1", "12", 0⟩, ⟨"§ 24, stk. 1", "13", 0⟩, ⟨"§ 24, stk. 1", "15", 0⟩, ⟨"§ 24, stk. 3", "24", 1⟩, ⟨"§ 24, stk. 3", "24", 2⟩, ⟨"§ 26", "24", 0⟩, ⟨"§ 26", "25", 0⟩, ⟨"§ 26", "7", 0⟩, ⟨"§ 27, stk. 2", "23", 0⟩, ⟨"§ 27, stk. 3", "27", 1⟩, ⟨"§ 27, stk. 3", "27", 2⟩, ⟨"§ 28, stk. 2", "28", 1⟩, ⟨"§ 29, stk. 2", "27", 1⟩, ⟨"§ 30", "4", 0⟩, ⟨"§ 34, stk. 2", "1", 0⟩, ⟨"§ 34, stk. 2", "32", 0⟩, ⟨"§ 34, stk. 2", "33", 0⟩, ⟨"§ 34, stk. 3", "32", 0⟩, ⟨"§ 34, stk. 3", "33", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20160061830
