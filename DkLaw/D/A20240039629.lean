import DkLaw.Basic

namespace DkLaw.D.A20240039629
open DkLaw

def law : Law :=
  ⟨"A20240039629", "/eli/lta/2024/396", "LBKH",
   "Bekendtgørelse af lov om erhvervsakademiuddannelser og professionsbacheloruddannelser", "LEP-loven",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "10 a" ⟨"active", 2, []⟩ .leaf)) "11" ⟨"repealed", 0, []⟩ (.node (.node .leaf "12" ⟨"repealed", 0, []⟩ .leaf) "13" ⟨"repealed", 0, []⟩ .leaf)) "14" ⟨"repealed", 0, []⟩ (.node (.node (.node .leaf "15" ⟨"repealed", 0, []⟩ .leaf) "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"repealed", 0, []⟩ (.node (.node .leaf "17 a" ⟨"active", 4, []⟩ .leaf) "18" ⟨"active", 6, []⟩ .leaf))) "19" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 4, []⟩ (.node (.node .leaf "22" ⟨"active", 4, []⟩ .leaf) "23" ⟨"active", 2, []⟩ .leaf)) "24" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "25" ⟨"active", 1, []⟩ .leaf) "26" ⟨"active", 3, []⟩ .leaf) "27" ⟨"active", 1, []⟩ (.node (.node .leaf "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 1, []⟩ .leaf)))) "3" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "30" ⟨"active", 1, []⟩ .leaf) "31" ⟨"active", 3, []⟩ .leaf) "31 a" ⟨"active", 3, []⟩ (.node (.node .leaf "32" ⟨"active", 3, []⟩ .leaf) "33" ⟨"active", 2, []⟩ .leaf)) "34" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "35" ⟨"repealed", 0, []⟩ .leaf) "36" ⟨"repealed", 0, []⟩ .leaf) "37" ⟨"active", 2, []⟩ (.node (.node .leaf "38" ⟨"active", 1, []⟩ .leaf) "39" ⟨"active", 5, []⟩ .leaf))) "4" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "40" ⟨"active", 1, []⟩ .leaf) "41" ⟨"active", 1, []⟩ .leaf) "42" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "7 a" ⟨"active", 1, []⟩ .leaf) "7 b" ⟨"active", 2, []⟩ .leaf) "7 c" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 1", "6", 0⟩, ⟨"§ 6, stk. 2", "5", 1⟩, ⟨"§ 7, stk. 1", "4", 0⟩, ⟨"§ 7, stk. 2", "5", 2⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 7 c, stk. 3", "7 c", 2⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 10 a, stk. 1", "8", 0⟩, ⟨"§ 10 a, stk. 1", "10", 0⟩, ⟨"§ 10 a, stk. 2", "10 a", 1⟩, ⟨"§ 18, stk. 6", "18", 5⟩, ⟨"§ 18, stk. 6", "18", 4⟩, ⟨"§ 22, stk. 1", "7 a", 0⟩, ⟨"§ 24, stk. 2", "24", 1⟩, ⟨"§ 26, stk. 2", "25", 0⟩, ⟨"§ 29", "23", 0⟩, ⟨"§ 31 a, stk. 2", "31 a", 1⟩, ⟨"§ 31 a, stk. 3", "31 a", 1⟩, ⟨"§ 32, stk. 3", "32", 1⟩, ⟨"§ 33, stk. 1", "25", 0⟩, ⟨"§ 33, stk. 1", "32", 0⟩, ⟨"§ 33, stk. 2", "32", 0⟩, ⟨"§ 34, stk. 3", "34", 2⟩, ⟨"§ 39, stk. 2", "4", 0⟩, ⟨"§ 39, stk. 2", "8", 0⟩, ⟨"§ 39, stk. 4", "39", 3⟩, ⟨"§ 39, stk. 5", "39", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20240039629
