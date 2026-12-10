import DkLaw.Basic

namespace DkLaw.D.B20210231105
open DkLaw

def law : Law :=
  ⟨"B20210231105", "/eli/lta/2021/2311", "BEKH",
   "Bekendtgørelse om den grundlæggende maritime uddannelse (GMU)", "GMU-bekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 6, []⟩ .leaf) "10" ⟨"active", 6, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 7, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 4, []⟩ .leaf) "17" ⟨"active", 3, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf)) "19" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf))) "21" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 8, []⟩ .leaf) "23" ⟨"active", 5, []⟩ (.node .leaf "24" ⟨"active", 1, []⟩ .leaf)) "25" ⟨"active", 3, []⟩ (.node (.node .leaf "26" ⟨"active", 2, []⟩ .leaf) "27" ⟨"active", 4, []⟩ .leaf)) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 5, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 8, stk. 1", "3", 2⟩, ⟨"§ 8, stk. 2", "10", 0⟩, ⟨"§ 9, stk. 2", "6", 0⟩, ⟨"§ 10, stk. 1", "3", 0⟩, ⟨"§ 13, stk. 1", "14", 0⟩, ⟨"§ 14", "15", 0⟩, ⟨"§ 15", "13", 2⟩, ⟨"§ 22, stk. 1", "1", 0⟩, ⟨"§ 22, stk. 3", "13", 2⟩, ⟨"§ 22, stk. 3", "13", 3⟩, ⟨"§ 22, stk. 3", "13", 4⟩, ⟨"§ 22, stk. 4", "13", 4⟩, ⟨"§ 22, stk. 5", "3", 2⟩, ⟨"§ 22, stk. 7", "16", 0⟩, ⟨"§ 22, stk. 7", "17", 0⟩, ⟨"§ 23, stk. 4", "23", 2⟩, ⟨"§ 23, stk. 4", "23", 3⟩, ⟨"§ 25, stk. 3", "25", 1⟩, ⟨"§ 27, stk. 3", "27", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210231105
