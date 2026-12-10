import DkLaw.Basic

namespace DkLaw.D.A20230038629
open DkLaw

def law : Law :=
  ⟨"A20230038629", "/eli/lta/2023/386", "LBKH",
   "Bekendtgørelse af lov om fremgangsmåden ved ekspropriation vedrørende fast ejendom", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 3, []⟩ (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 6, []⟩ (.node .leaf "16" ⟨"active", 3, []⟩ .leaf))) "17" ⟨"active", 6, []⟩ (.node (.node (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 6, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "20" ⟨"active", 1, []⟩ .leaf)) "21" ⟨"active", 2, []⟩ (.node (.node .leaf "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 2, []⟩ (.node .leaf "24" ⟨"active", 2, []⟩ .leaf)))) "25" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "26" ⟨"active", 2, []⟩ .leaf) "27" ⟨"active", 4, []⟩ .leaf) "28" ⟨"active", 1, []⟩ (.node .leaf "29" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 6, []⟩ (.node (.node .leaf "30" ⟨"repealed", 0, []⟩ .leaf) "31" ⟨"active", 1, []⟩ (.node .leaf "32" ⟨"active", 3, []⟩ .leaf))) "33" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "34" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 4, []⟩ .leaf)) "7" ⟨"active", 4, []⟩ (.node (.node .leaf "7 a" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 4", "3", 3⟩, ⟨"§ 6, stk. 1", "4", 0⟩, ⟨"§ 6, stk. 1", "6", 2⟩, ⟨"§ 6, stk. 2", "4", 0⟩, ⟨"§ 7, stk. 1", "19", 1⟩, ⟨"§ 7, stk. 2", "7", 3⟩, ⟨"§ 8", "5", 0⟩, ⟨"§ 8", "7", 0⟩, ⟨"§ 13, stk. 2", "15", 5⟩, ⟨"§ 15, stk. 2", "12", 2⟩, ⟨"§ 16, stk. 3", "2", 0⟩, ⟨"§ 17, stk. 1", "9", 0⟩, ⟨"§ 17, stk. 5", "19", 0⟩, ⟨"§ 19, stk. 1", "29", 0⟩, ⟨"§ 19, stk. 4", "29", 0⟩, ⟨"§ 19, stk. 5", "17", 4⟩, ⟨"§ 19, stk. 6", "16", 0⟩, ⟨"§ 20", "17", 0⟩, ⟨"§ 20", "19", 0⟩, ⟨"§ 21, stk. 2", "13", 0⟩, ⟨"§ 21, stk. 2", "15", 4⟩, ⟨"§ 21, stk. 2", "17", 0⟩, ⟨"§ 21, stk. 2", "19", 0⟩, ⟨"§ 22", "15", 4⟩, ⟨"§ 25, stk. 2", "2", 0⟩, ⟨"§ 26, stk. 1", "15", 4⟩, ⟨"§ 26, stk. 1", "19", 5⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20230038629
