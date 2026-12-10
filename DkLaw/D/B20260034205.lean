import DkLaw.Basic

namespace DkLaw.D.B20260034205
open DkLaw

def law : Law :=
  ⟨"B20260034205", "/eli/lta/2026/342", "BEKH",
   "Bekendtgørelse om tekniske og merkantile erhvervsakademiuddannelser og professionsbacheloruddannelser", "Teknisk LEP-bekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 4, []⟩ (.node .leaf "15" ⟨"active", 4, []⟩ .leaf))) "16" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 4, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node .leaf "19" ⟨"active", 4, []⟩ .leaf)) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 4, []⟩ (.node .leaf "22" ⟨"active", 5, []⟩ .leaf)))) "23" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 6, []⟩ .leaf) "25" ⟨"active", 2, []⟩ (.node .leaf "26" ⟨"active", 2, []⟩ .leaf)) "27" ⟨"active", 4, []⟩ (.node (.node .leaf "28" ⟨"active", 2, []⟩ .leaf) "29" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))) "30" ⟨"active", 7, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 3, []⟩ .leaf) "5" ⟨"active", 7, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "17", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 5, stk. 6", "5", 5⟩, ⟨"§ 10", "24", 0⟩, ⟨"§ 12", "11", 1⟩, ⟨"§ 14, stk. 2", "14", 3⟩, ⟨"§ 14, stk. 3", "23", 0⟩, ⟨"§ 15, stk. 1", "15", 3⟩, ⟨"§ 15, stk. 1", "15", 4⟩, ⟨"§ 16, stk. 1", "17", 0⟩, ⟨"§ 16, stk. 2", "17", 0⟩, ⟨"§ 16, stk. 2", "16", 3⟩, ⟨"§ 16, stk. 3", "23", 0⟩, ⟨"§ 17, stk. 2", "17", 3⟩, ⟨"§ 17, stk. 3", "23", 0⟩, ⟨"§ 20, stk. 1", "21", 0⟩, ⟨"§ 23, stk. 1", "24", 0⟩, ⟨"§ 23, stk. 2", "10", 0⟩, ⟨"§ 23, stk. 2", "24", 0⟩, ⟨"§ 23, stk. 2", "19", 0⟩, ⟨"§ 23, stk. 2", "25", 0⟩, ⟨"§ 24, stk. 4", "24", 2⟩, ⟨"§ 24, stk. 4", "24", 3⟩, ⟨"§ 25, stk. 2", "25", 1⟩, ⟨"§ 27, stk. 1", "22", 2⟩, ⟨"§ 28, stk. 2", "28", 1⟩, ⟨"§ 30, stk. 4", "30", 2⟩, ⟨"§ 30, stk. 6", "30", 2⟩, ⟨"§ 30, stk. 7", "30", 4⟩, ⟨"§ 30, stk. 7", "30", 6⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260034205
