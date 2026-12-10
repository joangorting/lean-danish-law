import DkLaw.Basic

namespace DkLaw.D.B20250118705
open DkLaw

def law : Law :=
  ⟨"B20250118705", "/eli/lta/2025/1187", "BEKH",
   "Bekendtgørelse om dyreejeres anvendelse af lægemidler til dyr m.v.", "Dyreejerbekendtgørelsen",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 5, []⟩ (.node (.node .leaf "14" ⟨"active", 9, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "17" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "18" ⟨"active", 4, []⟩ .leaf) "19" ⟨"active", 4, []⟩ (.node .leaf "2" ⟨"active", 2, []⟩ .leaf)) "20" ⟨"active", 3, []⟩ (.node (.node .leaf "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node .leaf "23" ⟨"active", 1, []⟩ .leaf)))) "24" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "25" ⟨"active", 7, []⟩ .leaf) "26" ⟨"active", 1, []⟩ (.node .leaf "27" ⟨"active", 1, []⟩ .leaf)) "28" ⟨"active", 2, []⟩ (.node (.node .leaf "29" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "30" ⟨"active", 1, []⟩ .leaf))) "31" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "32" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 5, []⟩ .leaf)) "6" ⟨"active", 7, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 8, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 6, stk. 6", "9", 1⟩, ⟨"§ 6, stk. 6", "6", 1⟩, ⟨"§ 6, stk. 7", "6", 1⟩, ⟨"§ 6, stk. 7", "6", 2⟩, ⟨"§ 7, stk. 1", "6", 1⟩, ⟨"§ 7, stk. 1", "6", 2⟩, ⟨"§ 8, stk. 1", "6", 1⟩, ⟨"§ 8, stk. 1", "6", 2⟩, ⟨"§ 9, stk. 5", "9", 1⟩, ⟨"§ 9, stk. 8", "9", 3⟩, ⟨"§ 13, stk. 1", "4", 0⟩, ⟨"§ 18, stk. 4", "18", 2⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 20, stk. 3", "20", 2⟩, ⟨"§ 21", "19", 1⟩, ⟨"§ 21", "19", 2⟩, ⟨"§ 22", "11", 1⟩, ⟨"§ 24", "6", 1⟩, ⟨"§ 24", "6", 6⟩, ⟨"§ 24", "7", 1⟩, ⟨"§ 24", "8", 1⟩, ⟨"§ 24", "9", 1⟩, ⟨"§ 31, stk. 1", "3", 0⟩, ⟨"§ 31, stk. 1", "4", 0⟩, ⟨"§ 31, stk. 1", "5", 1⟩, ⟨"§ 31, stk. 1", "5", 2⟩, ⟨"§ 31, stk. 1", "5", 4⟩, ⟨"§ 31, stk. 1", "5", 5⟩, ⟨"§ 31, stk. 1", "6", 1⟩, ⟨"§ 31, stk. 1", "7", 1⟩, ⟨"§ 31, stk. 1", "8", 1⟩, ⟨"§ 31, stk. 1", "9", 1⟩, ⟨"§ 31, stk. 1", "9", 3⟩, ⟨"§ 31, stk. 1", "9", 4⟩, ⟨"§ 31, stk. 1", "10", 0⟩, ⟨"§ 31, stk. 1", "11", 0⟩, ⟨"§ 31, stk. 1", "12", 1⟩, ⟨"§ 31, stk. 1", "12", 2⟩, ⟨"§ 31, stk. 1", "13", 1⟩, ⟨"§ 31, stk. 1", "13", 2⟩, ⟨"§ 31, stk. 1", "13", 3⟩, ⟨"§ 31, stk. 1", "13", 4⟩, ⟨"§ 31, stk. 1", "14", 1⟩, ⟨"§ 31, stk. 1", "14", 2⟩, ⟨"§ 31, stk. 1", "14", 3⟩, ⟨"§ 31, stk. 1", "14", 4⟩, ⟨"§ 31, stk. 1", "14", 5⟩, ⟨"§ 31, stk. 1", "14", 7⟩, ⟨"§ 31, stk. 1", "14", 8⟩, ⟨"§ 31, stk. 1", "14", 9⟩, ⟨"§ 31, stk. 1", "15", 0⟩, ⟨"§ 31, stk. 1", "23", 0⟩, ⟨"§ 31, stk. 1", "6", 6⟩, ⟨"§ 31, stk. 1", "6", 7⟩, ⟨"§ 31, stk. 1", "9", 5⟩, ⟨"§ 31, stk. 1", "19", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250118705
