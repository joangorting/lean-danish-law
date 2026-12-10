import DkLaw.Basic

namespace DkLaw.D.B20160161805
open DkLaw

def law : Law :=
  ⟨"B20160161805", "/eli/lta/2016/1618", "BEKH",
   "Bekendtgørelse om statstilskud til elintensive virksomheder", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 6, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 5, []⟩ .leaf) "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 5, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 4, []⟩ .leaf) "20" ⟨"active", 1, []⟩ (.node .leaf "21" ⟨"active", 6, []⟩ .leaf)) "22" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "23" ⟨"active", 4, []⟩ .leaf) "24" ⟨"active", 1, []⟩ .leaf) "25" ⟨"active", 3, []⟩ (.node .leaf "26" ⟨"active", 3, []⟩ .leaf)))) "27" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "28" ⟨"active", 2, []⟩ .leaf) "29" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "30" ⟨"active", 4, []⟩ .leaf)) "31" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "32" ⟨"active", 1, []⟩ .leaf) "33" ⟨"active", 2, []⟩ .leaf) "34" ⟨"active", 3, []⟩ (.node .leaf "35" ⟨"active", 1, []⟩ .leaf))) "36" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "37" ⟨"active", 3, []⟩ .leaf) "38" ⟨"active", 3, []⟩ .leaf) "39" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 1, stk. 4", "1", 2⟩, ⟨"§ 1, stk. 6", "1", 1⟩, ⟨"§ 1, stk. 6", "1", 2⟩, ⟨"§ 2, stk. 1", "1", 2⟩, ⟨"§ 2, stk. 2", "1", 0⟩, ⟨"§ 2, stk. 3", "1", 2⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 2⟩, ⟨"§ 2, stk. 4", "1", 2⟩, ⟨"§ 2, stk. 4", "2", 1⟩, ⟨"§ 2, stk. 4", "2", 2⟩, ⟨"§ 2, stk. 4", "2", 3⟩, ⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 17, stk. 1", "15", 3⟩, ⟨"§ 17, stk. 2", "25", 2⟩, ⟨"§ 17, stk. 2", "26", 1⟩, ⟨"§ 17, stk. 4", "9", 2⟩, ⟨"§ 22, stk. 2", "21", 4⟩, ⟨"§ 22, stk. 2", "22", 1⟩, ⟨"§ 23, stk. 1", "1", 0⟩, ⟨"§ 23, stk. 3", "1", 2⟩, ⟨"§ 26, stk. 1", "25", 3⟩, ⟨"§ 27, stk. 1", "27", 2⟩, ⟨"§ 27, stk. 2", "26", 2⟩, ⟨"§ 28, stk. 2", "28", 1⟩, ⟨"§ 29", "16", 0⟩, ⟨"§ 30, stk. 1", "29", 0⟩, ⟨"§ 30, stk. 2", "36", 0⟩, ⟨"§ 36, stk. 2", "15", 1⟩, ⟨"§ 37, stk. 1", "26", 0⟩, ⟨"§ 37, stk. 1", "29", 0⟩, ⟨"§ 37, stk. 1", "30", 0⟩, ⟨"§ 37, stk. 3", "37", 1⟩, ⟨"§ 38, stk. 1", "16", 0⟩, ⟨"§ 38, stk. 1", "33", 0⟩, ⟨"§ 38, stk. 2", "38", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20160161805
