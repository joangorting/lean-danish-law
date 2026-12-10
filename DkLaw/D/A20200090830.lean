import DkLaw.Basic

namespace DkLaw.D.A20200090830
open DkLaw

def law : Law :=
  ⟨"A20200090830", "/eli/lta/2020/908", "LOVH",
   "Lov om ejerlejligheder", "Ejerlejlighedsloven",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 5, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 3, []⟩ .leaf))) "17" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 7, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf)) "20" ⟨"active", 3, []⟩ (.node (.node .leaf "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node .leaf "23" ⟨"active", 6, []⟩ .leaf)))) "24" ⟨"active", 4, []⟩ (.node (.node (.node (.node (.node .leaf "25" ⟨"active", 2, []⟩ .leaf) "26" ⟨"active", 2, []⟩ .leaf) "27" ⟨"active", 2, []⟩ (.node .leaf "28" ⟨"active", 3, []⟩ .leaf)) "29" ⟨"active", 5, []⟩ (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "30" ⟨"active", 1, []⟩ (.node .leaf "31" ⟨"active", 1, []⟩ .leaf))) "32" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "33" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 7, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 6, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "3", 0⟩, ⟨"§ 1, stk. 1", "11", 0⟩, ⟨"§ 1, stk. 1", "13", 0⟩, ⟨"§ 1, stk. 2", "12", 0⟩, ⟨"§ 1, stk. 2", "14", 0⟩, ⟨"§ 1, stk. 2", "23", 0⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 5, stk. 6", "20", 2⟩, ⟨"§ 5, stk. 6", "23", 3⟩, ⟨"§ 7, stk. 1", "3", 1⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 9, stk. 3", "9", 2⟩, ⟨"§ 10, stk. 4", "10", 3⟩, ⟨"§ 13", "15", 0⟩, ⟨"§ 13", "17", 0⟩, ⟨"§ 14", "16", 1⟩, ⟨"§ 15", "16", 1⟩, ⟨"§ 19, stk. 1", "17", 0⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 19, stk. 3", "19", 1⟩, ⟨"§ 19, stk. 4", "19", 1⟩, ⟨"§ 19, stk. 5", "17", 0⟩, ⟨"§ 19, stk. 5", "19", 1⟩, ⟨"§ 19, stk. 6", "19", 1⟩, ⟨"§ 20, stk. 1", "15", 0⟩, ⟨"§ 20, stk. 1", "17", 0⟩, ⟨"§ 20, stk. 3", "20", 1⟩, ⟨"§ 23, stk. 1", "23", 2⟩, ⟨"§ 23, stk. 1", "23", 3⟩, ⟨"§ 23, stk. 1", "23", 4⟩, ⟨"§ 23, stk. 1", "23", 5⟩, ⟨"§ 23, stk. 1", "23", 6⟩, ⟨"§ 24, stk. 2", "24", 1⟩, ⟨"§ 24, stk. 4", "24", 1⟩, ⟨"§ 25, stk. 1", "24", 1⟩, ⟨"§ 25, stk. 1", "24", 2⟩, ⟨"§ 25, stk. 2", "24", 1⟩, ⟨"§ 25, stk. 2", "25", 1⟩, ⟨"§ 28, stk. 2", "19", 6⟩, ⟨"§ 28, stk. 2", "20", 3⟩, ⟨"§ 29, stk. 2", "9", 0⟩, ⟨"§ 29, stk. 2", "11", 0⟩, ⟨"§ 29, stk. 5", "29", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20200090830
