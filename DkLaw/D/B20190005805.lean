import DkLaw.Basic

namespace DkLaw.D.B20190005805
open DkLaw

def law : Law :=
  ⟨"B20190005805", "/eli/lta/2019/58", "BEKH",
   "Bekendtgørelse om kvalitet og sikkerhed ved håndtering af humane væv og celler", "Vævsbekendtgørelsen",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 3, []⟩ .leaf))) "17" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "18" ⟨"active", 4, []⟩ .leaf) "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "20" ⟨"active", 3, []⟩ .leaf)) "21" ⟨"active", 4, []⟩ (.node (.node .leaf "22" ⟨"active", 6, []⟩ .leaf) "23" ⟨"active", 3, []⟩ (.node .leaf "24" ⟨"active", 7, []⟩ .leaf)))) "25" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "26" ⟨"active", 8, []⟩ .leaf) "27" ⟨"active", 2, []⟩ .leaf) "28" ⟨"active", 1, []⟩ (.node .leaf "29" ⟨"active", 2, []⟩ .leaf)) "3" ⟨"active", 4, []⟩ (.node (.node .leaf "30" ⟨"active", 1, []⟩ .leaf) "31" ⟨"active", 1, []⟩ (.node .leaf "32" ⟨"active", 1, []⟩ .leaf))) "33" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "34" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 5, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 4", "3", 2⟩, ⟨"§ 4, stk. 3", "5", 0⟩, ⟨"§ 6, stk. 2", "29", 2⟩, ⟨"§ 6, stk. 2", "27", 0⟩, ⟨"§ 6, stk. 2", "29", 0⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 7, stk. 5", "7", 1⟩, ⟨"§ 7, stk. 5", "7", 2⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 12, stk. 2", "18", 0⟩, ⟨"§ 12, stk. 3", "20", 0⟩, ⟨"§ 12, stk. 3", "21", 0⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 21, stk. 3", "21", 2⟩, ⟨"§ 22, stk. 4", "20", 1⟩, ⟨"§ 22, stk. 4", "20", 3⟩, ⟨"§ 23, stk. 2", "23", 1⟩, ⟨"§ 24, stk. 2", "24", 1⟩, ⟨"§ 24, stk. 3", "24", 1⟩, ⟨"§ 24, stk. 6", "24", 3⟩, ⟨"§ 24, stk. 6", "24", 4⟩, ⟨"§ 26, stk. 4", "26", 1⟩, ⟨"§ 26, stk. 7", "26", 4⟩, ⟨"§ 26, stk. 7", "26", 5⟩, ⟨"§ 27, stk. 2", "27", 1⟩, ⟨"§ 29, stk. 2", "29", 1⟩, ⟨"§ 30", "27", 0⟩, ⟨"§ 30", "29", 0⟩, ⟨"§ 30", "10", 2⟩, ⟨"§ 32", "18", 2⟩, ⟨"§ 32", "18", 3⟩, ⟨"§ 32", "18", 4⟩, ⟨"§ 33, stk. 1", "2", 0⟩, ⟨"§ 33, stk. 1", "4", 0⟩, ⟨"§ 33, stk. 1", "6", 0⟩, ⟨"§ 33, stk. 1", "18", 0⟩, ⟨"§ 33, stk. 1", "20", 0⟩, ⟨"§ 33, stk. 1", "31", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190005805
