import DkLaw.Basic

namespace DkLaw.D.B20260013105
open DkLaw

def law : Law :=
  ⟨"B20260013105", "/eli/lta/2026/131", "BEKH",
   "Bekendtgørelse om tilskud til kvælstofreducerende virkemidler for planperioden 2026/2027 m.v.", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 7, []⟩ .leaf) "16" ⟨"active", 2, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 1, []⟩ (.node .leaf "21" ⟨"active", 2, []⟩ .leaf)) "22" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "23" ⟨"active", 2, []⟩ .leaf) "24" ⟨"active", 1, []⟩ .leaf) "25" ⟨"active", 2, []⟩ (.node .leaf "26" ⟨"active", 3, []⟩ .leaf)))) "27" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "30" ⟨"active", 2, []⟩ .leaf)) "31" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "32" ⟨"active", 1, []⟩ .leaf) "33" ⟨"active", 4, []⟩ .leaf) "34" ⟨"active", 1, []⟩ (.node .leaf "35" ⟨"active", 2, []⟩ .leaf))) "36" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "37" ⟨"active", 3, []⟩ .leaf) "38" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 0⟩, ⟨"§ 1, stk. 2", "2", 0⟩, ⟨"§ 1, stk. 3", "2", 0⟩, ⟨"§ 2", "5", 1⟩, ⟨"§ 2", "1", 2⟩, ⟨"§ 3", "33", 4⟩, ⟨"§ 4, stk. 2", "14", 1⟩, ⟨"§ 4, stk. 3", "15", 1⟩, ⟨"§ 5, stk. 1", "3", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 6, stk. 1", "6", 2⟩, ⟨"§ 6, stk. 1", "6", 3⟩, ⟨"§ 6, stk. 2", "1", 3⟩, ⟨"§ 6, stk. 2", "1", 2⟩, ⟨"§ 7", "1", 3⟩, ⟨"§ 9, stk. 2", "1", 2⟩, ⟨"§ 9, stk. 3", "1", 2⟩, ⟨"§ 11", "5", 1⟩, ⟨"§ 13", "12", 0⟩, ⟨"§ 13", "1", 2⟩, ⟨"§ 14", "9", 2⟩, ⟨"§ 15, stk. 4", "32", 0⟩, ⟨"§ 16, stk. 1", "1", 2⟩, ⟨"§ 16, stk. 1", "3", 0⟩, ⟨"§ 16, stk. 1", "11", 0⟩, ⟨"§ 16, stk. 2", "15", 5⟩, ⟨"§ 19", "3", 0⟩, ⟨"§ 21, stk. 2", "27", 0⟩, ⟨"§ 23, stk. 2", "23", 1⟩, ⟨"§ 25, stk. 1", "1", 2⟩, ⟨"§ 28", "27", 0⟩, ⟨"§ 28", "22", 0⟩, ⟨"§ 30, stk. 2", "30", 1⟩, ⟨"§ 31, stk. 3", "31", 1⟩, ⟨"§ 33, stk. 1", "9", 1⟩, ⟨"§ 33, stk. 2", "33", 1⟩, ⟨"§ 33, stk. 3", "33", 1⟩, ⟨"§ 33, stk. 4", "33", 3⟩, ⟨"§ 34", "8", 2⟩, ⟨"§ 34", "32", 0⟩, ⟨"§ 34", "33", 0⟩, ⟨"§ 35, stk. 2", "9", 2⟩, ⟨"§ 35, stk. 2", "9", 3⟩, ⟨"§ 35, stk. 2", "15", 5⟩, ⟨"§ 35, stk. 2", "16", 2⟩, ⟨"§ 35, stk. 2", "17", 0⟩, ⟨"§ 37, stk. 1", "36", 0⟩, ⟨"§ 37, stk. 3", "37", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260013105
