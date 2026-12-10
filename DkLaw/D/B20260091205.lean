import DkLaw.Basic

namespace DkLaw.D.B20260091205
open DkLaw

def law : Law :=
  ⟨"B20260091205", "/eli/lta/2026/912", "BEKH",
   "Bekendtgørelse om indsamling m.v.", "Indsamlingsbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 9, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node (.node .leaf "12" ⟨"active", 5, []⟩ .leaf) "13" ⟨"active", 3, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 2, []⟩ .leaf) "19" ⟨"active", 4, []⟩ .leaf))) "2" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node (.node .leaf "23" ⟨"active", 5, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 5, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "6", 1⟩, ⟨"§ 2, stk. 4", "2", 2⟩, ⟨"§ 6, stk. 4", "2", 2⟩, ⟨"§ 6, stk. 4", "6", 1⟩, ⟨"§ 8, stk. 1", "8", 2⟩, ⟨"§ 8, stk. 1", "8", 3⟩, ⟨"§ 8, stk. 1", "8", 4⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 8, stk. 4", "8", 1⟩, ⟨"§ 8, stk. 5", "8", 1⟩, ⟨"§ 9, stk. 1", "8", 1⟩, ⟨"§ 9, stk. 2", "8", 1⟩, ⟨"§ 10, stk. 1", "7", 2⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 10, stk. 5", "7", 2⟩, ⟨"§ 10, stk. 6", "10", 5⟩, ⟨"§ 10, stk. 7", "10", 5⟩, ⟨"§ 10, stk. 8", "10", 1⟩, ⟨"§ 10, stk. 8", "10", 5⟩, ⟨"§ 11, stk. 1", "7", 2⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 12, stk. 1", "7", 2⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 13, stk. 1", "10", 0⟩, ⟨"§ 13, stk. 1", "12", 0⟩, ⟨"§ 13, stk. 1", "10", 5⟩, ⟨"§ 13, stk. 2", "7", 1⟩, ⟨"§ 13, stk. 2", "7", 2⟩, ⟨"§ 13, stk. 3", "10", 1⟩, ⟨"§ 13, stk. 3", "11", 1⟩, ⟨"§ 13, stk. 3", "12", 1⟩, ⟨"§ 14, stk. 1", "13", 1⟩, ⟨"§ 14, stk. 1", "10", 2⟩, ⟨"§ 14, stk. 1", "10", 6⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 15", "10", 0⟩, ⟨"§ 15", "12", 0⟩, ⟨"§ 19, stk. 3", "19", 1⟩, ⟨"§ 19, stk. 4", "19", 1⟩, ⟨"§ 22, stk. 1", "1", 0⟩, ⟨"§ 22, stk. 1", "6", 0⟩, ⟨"§ 22, stk. 1", "7", 1⟩, ⟨"§ 22, stk. 1", "8", 0⟩, ⟨"§ 22, stk. 1", "10", 0⟩, ⟨"§ 22, stk. 1", "13", 0⟩, ⟨"§ 22, stk. 1", "15", 0⟩, ⟨"§ 22, stk. 1", "18", 1⟩, ⟨"§ 22, stk. 1", "5", 1⟩, ⟨"§ 22, stk. 1", "18", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260091205
