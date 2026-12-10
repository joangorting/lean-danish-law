import DkLaw.Basic

namespace DkLaw.D.B20240132905
open DkLaw

def law : Law :=
  ⟨"B20240132905", "/eli/lta/2024/1329", "BEKH",
   "Bekendtgørelse om administration og revision af promille- og produktionsafgiftsfondene m.v. inden for jordbrugsområdet", "Administrationsbekendtgørelsen",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "17" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "18" ⟨"active", 2, []⟩ .leaf) "19" ⟨"active", 6, []⟩ (.node .leaf "2" ⟨"active", 4, []⟩ .leaf)) "20" ⟨"active", 4, []⟩ (.node (.node .leaf "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 6, []⟩ (.node .leaf "23" ⟨"active", 3, []⟩ .leaf)))) "24" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "25" ⟨"active", 1, []⟩ .leaf) "26" ⟨"active", 2, []⟩ .leaf) "27" ⟨"active", 1, []⟩ (.node .leaf "28" ⟨"active", 3, []⟩ .leaf)) "29" ⟨"active", 3, []⟩ (.node (.node .leaf "3" ⟨"active", 5, []⟩ .leaf) "30" ⟨"active", 5, []⟩ (.node .leaf "31" ⟨"active", 1, []⟩ .leaf))) "32" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "33" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 3, stk. 3", "16", 0⟩, ⟨"§ 10, stk. 3", "9", 2⟩, ⟨"§ 10, stk. 3", "9", 3⟩, ⟨"§ 10, stk. 3", "9", 4⟩, ⟨"§ 11, stk. 3", "16", 0⟩, ⟨"§ 11, stk. 3", "11", 1⟩, ⟨"§ 11, stk. 3", "11", 2⟩, ⟨"§ 12, stk. 2", "15", 0⟩, ⟨"§ 17, stk. 1", "11", 1⟩, ⟨"§ 17, stk. 3", "17", 3⟩, ⟨"§ 18, stk. 1", "16", 2⟩, ⟨"§ 18, stk. 1", "16", 0⟩, ⟨"§ 19, stk. 1", "20", 0⟩, ⟨"§ 24, stk. 1", "22", 0⟩, ⟨"§ 30, stk. 2", "11", 1⟩, ⟨"§ 30, stk. 2", "11", 2⟩, ⟨"§ 30, stk. 2", "11", 3⟩, ⟨"§ 30, stk. 2", "11", 4⟩, ⟨"§ 30, stk. 2", "15", 0⟩, ⟨"§ 30, stk. 2", "16", 0⟩, ⟨"§ 30, stk. 2", "17", 2⟩, ⟨"§ 30, stk. 2", "17", 3⟩, ⟨"§ 30, stk. 2", "18", 1⟩, ⟨"§ 30, stk. 2", "18", 2⟩, ⟨"§ 30, stk. 5", "30", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240132905
