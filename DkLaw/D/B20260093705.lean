import DkLaw.Basic

namespace DkLaw.D.B20260093705
open DkLaw

def law : Law :=
  ⟨"B20260093705", "/eli/lta/2026/937", "BEKH",
   "Bekendtgørelse om museer m.v.", "Museumsbekendtgørelsen",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 5, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "17" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "18" ⟨"active", 4, []⟩ .leaf) "19" ⟨"active", 1, []⟩ (.node .leaf "2" ⟨"active", 3, []⟩ .leaf)) "20" ⟨"active", 8, []⟩ (.node (.node .leaf "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 5, []⟩ (.node .leaf "23" ⟨"active", 6, []⟩ .leaf)))) "24" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "25" ⟨"active", 5, []⟩ .leaf) "26" ⟨"active", 2, []⟩ .leaf) "27" ⟨"active", 4, []⟩ (.node .leaf "28" ⟨"active", 1, []⟩ .leaf)) "29" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "30" ⟨"active", 2, []⟩ (.node .leaf "31" ⟨"active", 2, []⟩ .leaf))) "32" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "33" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 4, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4", "10", 2⟩, ⟨"§ 4", "10", 3⟩, ⟨"§ 11, stk. 5", "15", 1⟩, ⟨"§ 12", "11", 4⟩, ⟨"§ 12", "11", 5⟩, ⟨"§ 13", "12", 0⟩, ⟨"§ 13", "11", 3⟩, ⟨"§ 13", "11", 4⟩, ⟨"§ 13", "11", 5⟩, ⟨"§ 14", "11", 4⟩, ⟨"§ 14", "11", 5⟩, ⟨"§ 15", "14", 0⟩, ⟨"§ 15", "11", 4⟩, ⟨"§ 15", "11", 5⟩, ⟨"§ 16", "14", 0⟩, ⟨"§ 17", "12", 0⟩, ⟨"§ 17", "16", 0⟩, ⟨"§ 17", "11", 3⟩, ⟨"§ 17", "11", 4⟩, ⟨"§ 17", "11", 5⟩, ⟨"§ 18, stk. 2", "11", 0⟩, ⟨"§ 18, stk. 2", "17", 0⟩, ⟨"§ 20, stk. 1", "20", 2⟩, ⟨"§ 20, stk. 1", "20", 3⟩, ⟨"§ 20, stk. 1", "20", 4⟩, ⟨"§ 20, stk. 1", "20", 5⟩, ⟨"§ 20, stk. 1", "20", 6⟩, ⟨"§ 20, stk. 1", "20", 7⟩, ⟨"§ 20, stk. 1", "20", 8⟩, ⟨"§ 20, stk. 4", "20", 1⟩, ⟨"§ 20, stk. 8", "9", 0⟩, ⟨"§ 21", "20", 0⟩, ⟨"§ 22, stk. 1", "22", 2⟩, ⟨"§ 22, stk. 1", "22", 3⟩, ⟨"§ 22, stk. 1", "22", 4⟩, ⟨"§ 22, stk. 1", "22", 5⟩, ⟨"§ 24", "20", 0⟩, ⟨"§ 24", "21", 0⟩, ⟨"§ 24", "22", 0⟩, ⟨"§ 24", "23", 0⟩, ⟨"§ 24", "26", 1⟩, ⟨"§ 26, stk. 1", "20", 0⟩, ⟨"§ 26, stk. 1", "23", 0⟩, ⟨"§ 30, stk. 2", "30", 1⟩, ⟨"§ 33", "20", 0⟩, ⟨"§ 33", "21", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260093705
