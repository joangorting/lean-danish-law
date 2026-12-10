import DkLaw.Basic

namespace DkLaw.D.A20020108930
open DkLaw

def law : Law :=
  ⟨"A20020108930", "/eli/lta/2002/1089", "LOVH",
   "Lov om støttede private ungdomsboliger", "Ungdomsboligloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "16" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node .leaf "19" ⟨"active", 1, []⟩ .leaf)) "2" ⟨"active", 6, []⟩ (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node .leaf "22" ⟨"active", 3, []⟩ .leaf)))) "23" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 1, []⟩ .leaf) "25" ⟨"active", 6, []⟩ (.node .leaf "26" ⟨"active", 2, []⟩ .leaf)) "27" ⟨"active", 1, []⟩ (.node (.node .leaf "28" ⟨"active", 2, []⟩ .leaf) "29" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))) "30" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "31" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 4, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 6, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 6", "2", 1⟩, ⟨"§ 3", "1", 0⟩, ⟨"§ 4, stk. 1", "2", 1⟩, ⟨"§ 4, stk. 3", "22", 2⟩, ⟨"§ 6, stk. 1", "2", 0⟩, ⟨"§ 6, stk. 1", "4", 0⟩, ⟨"§ 7, stk. 4", "7", 2⟩, ⟨"§ 7, stk. 5", "7", 1⟩, ⟨"§ 8", "7", 4⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 10", "9", 0⟩, ⟨"§ 10", "9", 2⟩, ⟨"§ 11", "9", 0⟩, ⟨"§ 11", "10", 1⟩, ⟨"§ 12", "9", 0⟩, ⟨"§ 12", "10", 0⟩, ⟨"§ 13, stk. 1", "7", 5⟩, ⟨"§ 13, stk. 1", "7", 6⟩, ⟨"§ 14", "7", 1⟩, ⟨"§ 15", "7", 1⟩, ⟨"§ 19", "9", 0⟩, ⟨"§ 19", "18", 0⟩, ⟨"§ 20", "13", 0⟩, ⟨"§ 22, stk. 2", "5", 0⟩, ⟨"§ 22, stk. 2", "7", 4⟩, ⟨"§ 23, stk. 1", "7", 4⟩, ⟨"§ 23, stk. 1", "7", 1⟩, ⟨"§ 23, stk. 1", "7", 2⟩, ⟨"§ 23, stk. 1", "7", 3⟩, ⟨"§ 23, stk. 1", "13", 0⟩, ⟨"§ 23, stk. 1", "15", 0⟩, ⟨"§ 23, stk. 1", "7", 5⟩, ⟨"§ 23, stk. 1", "7", 6⟩, ⟨"§ 23, stk. 2", "23", 1⟩, ⟨"§ 24", "21", 0⟩, ⟨"§ 24", "23", 0⟩, ⟨"§ 25, stk. 2", "2", 1⟩, ⟨"§ 25, stk. 2", "4", 1⟩, ⟨"§ 25, stk. 3", "4", 1⟩, ⟨"§ 25, stk. 3", "25", 2⟩, ⟨"§ 25, stk. 4", "2", 1⟩, ⟨"§ 25, stk. 4", "4", 1⟩, ⟨"§ 26, stk. 1", "7", 0⟩, ⟨"§ 26, stk. 1", "9", 0⟩, ⟨"§ 26, stk. 1", "10", 0⟩, ⟨"§ 26, stk. 1", "13", 2⟩, ⟨"§ 26, stk. 1", "15", 0⟩, ⟨"§ 29, stk. 1", "7 v", 0⟩, ⟨"§ 30", "68", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 29, stk. 1", "§ 7 v", "missing_para"⟩, ⟨"§ 30", "§ 68", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20020108930
