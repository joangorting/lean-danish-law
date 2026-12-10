import DkLaw.Basic

namespace DkLaw.D.B20240091205
open DkLaw

def law : Law :=
  ⟨"B20240091205", "/eli/lta/2024/912", "BEKH",
   "Bekendtgørelse om diplomuddannelser", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 5, []⟩ .leaf)) "15" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 5, []⟩ .leaf)) "19" ⟨"active", 3, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 3, []⟩ .leaf))) "21" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 3, []⟩ (.node .leaf "24" ⟨"active", 1, []⟩ .leaf)) "25" ⟨"active", 2, []⟩ (.node (.node .leaf "26" ⟨"active", 3, []⟩ .leaf) "27" ⟨"active", 2, []⟩ .leaf)) "3" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 7, []⟩ .leaf) "5" ⟨"active", 6, []⟩ (.node .leaf "6" ⟨"active", 5, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 7", "19", 0⟩, ⟨"§ 5, stk. 1", "14", 2⟩, ⟨"§ 5, stk. 4", "14", 2⟩, ⟨"§ 6, stk. 4", "6", 1⟩, ⟨"§ 11, stk. 3", "11", 2⟩, ⟨"§ 19, stk. 2", "2", 0⟩, ⟨"§ 19, stk. 2", "6", 3⟩, ⟨"§ 19, stk. 2", "6", 5⟩, ⟨"§ 19, stk. 2", "6", 0⟩, ⟨"§ 19, stk. 2", "6", 1⟩, ⟨"§ 19, stk. 2", "5", 1⟩, ⟨"§ 19, stk. 2", "5", 5⟩, ⟨"§ 19, stk. 2", "14", 3⟩, ⟨"§ 19, stk. 2", "14", 4⟩, ⟨"§ 19, stk. 2", "14", 5⟩, ⟨"§ 19, stk. 2", "15", 2⟩, ⟨"§ 19, stk. 2", "16", 2⟩, ⟨"§ 19, stk. 2", "23", 0⟩, ⟨"§ 25, stk. 2", "25", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240091205
