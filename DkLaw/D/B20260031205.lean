import DkLaw.Basic

namespace DkLaw.D.B20260031205
open DkLaw

def law : Law :=
  ⟨"B20260031205", "/eli/lta/2026/312", "BEKH",
   "Bekendtgørelse om erhvervsakademiuddannelser og professionsbacheloruddannelser", "LEP-bekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 3, []⟩ .leaf)) "15" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 4, []⟩ (.node .leaf "18" ⟨"active", 2, []⟩ .leaf)) "19" ⟨"active", 4, []⟩ (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 5, []⟩ .leaf))) "21" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 6, []⟩ .leaf) "23" ⟨"active", 2, []⟩ (.node .leaf "24" ⟨"active", 2, []⟩ .leaf)) "25" ⟨"active", 2, []⟩ (.node (.node .leaf "26" ⟨"active", 1, []⟩ .leaf) "27" ⟨"active", 3, []⟩ .leaf)) "3" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 7, []⟩ .leaf) "5" ⟨"active", 2, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "15", 0⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 4, stk. 6", "4", 5⟩, ⟨"§ 9", "22", 0⟩, ⟨"§ 11", "10", 1⟩, ⟨"§ 14, stk. 1", "15", 0⟩, ⟨"§ 14, stk. 2", "15", 0⟩, ⟨"§ 14, stk. 2", "14", 2⟩, ⟨"§ 18, stk. 1", "19", 0⟩, ⟨"§ 21, stk. 1", "22", 0⟩, ⟨"§ 21, stk. 2", "9", 0⟩, ⟨"§ 21, stk. 2", "22", 0⟩, ⟨"§ 21, stk. 2", "17", 0⟩, ⟨"§ 21, stk. 2", "23", 0⟩, ⟨"§ 22, stk. 4", "22", 2⟩, ⟨"§ 22, stk. 4", "22", 3⟩, ⟨"§ 23, stk. 2", "23", 1⟩, ⟨"§ 25, stk. 2", "25", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260031205
