import DkLaw.Basic

namespace DkLaw.D.A20130010029
open DkLaw

def law : Law :=
  ⟨"A20130010029", "/eli/lta/2013/100", "LBKH",
   "Bekendtgørelse af lov om biblioteksvirksomhed", "Biblioteksloven",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 2, []⟩ (.node .leaf "17" ⟨"active", 2, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 6, []⟩ (.node .leaf "21" ⟨"active", 1, []⟩ .leaf)) "22" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "23" ⟨"active", 2, []⟩ .leaf) "24" ⟨"active", 1, []⟩ .leaf) "25" ⟨"active", 1, []⟩ (.node .leaf "26" ⟨"active", 1, []⟩ .leaf)))) "27" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "28" ⟨"active", 2, []⟩ .leaf) "29" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 4, []⟩ (.node .leaf "30" ⟨"active", 3, []⟩ .leaf)) "31" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "32" ⟨"repealed", 0, []⟩ .leaf) "33" ⟨"repealed", 0, []⟩ .leaf) "33 a" ⟨"repealed", 0, []⟩ (.node .leaf "34" ⟨"repealed", 0, []⟩ .leaf))) "35" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "36" ⟨"active", 3, []⟩ .leaf) "37" ⟨"active", 2, []⟩ .leaf) "38" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 1", "1", 1⟩, ⟨"§ 8", "9", 0⟩, ⟨"§ 8", "18", 0⟩, ⟨"§ 9", "11", 0⟩, ⟨"§ 13, stk. 4", "13", 2⟩, ⟨"§ 13, stk. 4", "13", 3⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 19", "20", 0⟩, ⟨"§ 19", "29", 0⟩, ⟨"§ 20, stk. 2", "20", 1⟩, ⟨"§ 20, stk. 3", "20", 1⟩, ⟨"§ 20, stk. 4", "20", 1⟩, ⟨"§ 20, stk. 6", "20", 4⟩, ⟨"§ 20, stk. 6", "20", 1⟩, ⟨"§ 20, stk. 6", "20", 5⟩, ⟨"§ 22, stk. 2", "22", 1⟩, ⟨"§ 23, stk. 2", "23", 1⟩, ⟨"§ 25", "13", 2⟩, ⟨"§ 25", "13", 3⟩, ⟨"§ 25", "27", 1⟩, ⟨"§ 25", "29", 0⟩, ⟨"§ 26", "13", 2⟩, ⟨"§ 26", "13", 3⟩, ⟨"§ 27, stk. 1", "13", 2⟩, ⟨"§ 27, stk. 1", "13", 3⟩, ⟨"§ 27, stk. 2", "27", 1⟩, ⟨"§ 30, stk. 3", "30", 1⟩, ⟨"§ 31, stk. 2", "21", 0⟩, ⟨"§ 31, stk. 2", "28", 0⟩, ⟨"§ 36, stk. 2", "5", 1⟩, ⟨"§ 36, stk. 3", "21", 0⟩, ⟨"§ 36, stk. 3", "28", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20130010029
