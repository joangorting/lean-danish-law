import DkLaw.Basic

namespace DkLaw.D.B20240153005
open DkLaw

def law : Law :=
  ⟨"B20240153005", "/eli/lta/2024/1530", "BEKH",
   "Bekendtgørelse om de regionale TV 2-virksomheder", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 8, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 7, []⟩ (.node .leaf "15" ⟨"active", 5, []⟩ .leaf))) "16" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node .leaf "19" ⟨"active", 6, []⟩ .leaf)) "2" ⟨"active", 3, []⟩ (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node .leaf "22" ⟨"active", 7, []⟩ .leaf)))) "23" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 4, []⟩ .leaf) "25" ⟨"active", 5, []⟩ (.node .leaf "26" ⟨"active", 3, []⟩ .leaf)) "27" ⟨"active", 2, []⟩ (.node (.node .leaf "28" ⟨"active", 6, []⟩ .leaf) "29" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))) "30" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 4, []⟩ .leaf) "5" ⟨"active", 2, []⟩ (.node .leaf "6" ⟨"active", 3, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 4", "4", 1⟩, ⟨"§ 4, stk. 4", "4", 2⟩, ⟨"§ 4, stk. 4", "4", 3⟩, ⟨"§ 10, stk. 7", "10", 4⟩, ⟨"§ 16", "15", 1⟩, ⟨"§ 19, stk. 6", "19", 5⟩, ⟨"§ 23, stk. 1", "24", 0⟩, ⟨"§ 23, stk. 2", "10", 0⟩, ⟨"§ 24, stk. 4", "23", 2⟩, ⟨"§ 26, stk. 2", "25", 5⟩, ⟨"§ 27, stk. 1", "2", 0⟩, ⟨"§ 27, stk. 2", "27", 1⟩, ⟨"§ 28, stk. 1", "26", 0⟩, ⟨"§ 28, stk. 4", "28", 2⟩, ⟨"§ 30, stk. 3", "5", 0⟩, ⟨"§ 30, stk. 3", "6", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240153005
