import DkLaw.Basic

namespace DkLaw.D.B19950087205
open DkLaw

def law : Law :=
  ⟨"B19950087205", "/eli/lta/1995/872", "BEKH",
   "Bekendtgørelse om serieregnskaber i realkreditinstitutter", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 3, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 3, []⟩ .leaf))) "17" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 1, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf)) "20" ⟨"active", 1, []⟩ (.node (.node .leaf "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node .leaf "23" ⟨"active", 1, []⟩ .leaf)))) "24" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "25" ⟨"active", 2, []⟩ .leaf) "26" ⟨"active", 1, []⟩ (.node .leaf "27" ⟨"active", 2, []⟩ .leaf)) "28" ⟨"active", 1, []⟩ (.node (.node .leaf "29" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "30" ⟨"active", 5, []⟩ .leaf))) "31" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "32" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "3", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5", "4", 1⟩, ⟨"§ 6", "4", 1⟩, ⟨"§ 7, stk. 1", "4", 1⟩, ⟨"§ 7, stk. 1", "3", 0⟩, ⟨"§ 8", "4", 1⟩, ⟨"§ 9, stk. 1", "4", 1⟩, ⟨"§ 9, stk. 2", "3", 0⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 10, stk. 1", "4", 1⟩, ⟨"§ 10, stk. 2", "3", 0⟩, ⟨"§ 11, stk. 1", "4", 1⟩, ⟨"§ 11, stk. 2", "3", 0⟩, ⟨"§ 11, stk. 3", "11", 1⟩, ⟨"§ 12, stk. 1", "4", 1⟩, ⟨"§ 13, stk. 1", "4", 1⟩, ⟨"§ 13, stk. 3", "13", 2⟩, ⟨"§ 16, stk. 3", "16", 1⟩, ⟨"§ 16, stk. 3", "16", 2⟩, ⟨"§ 18", "17", 0⟩, ⟨"§ 22", "14", 0⟩, ⟨"§ 29", "15", 0⟩, ⟨"§ 30, stk. 5", "30", 4⟩, ⟨"§ 31, stk. 1", "1", 1⟩, ⟨"§ 31, stk. 1", "1", 2⟩, ⟨"§ 31, stk. 1", "1", 3⟩, ⟨"§ 31, stk. 1", "3", 3⟩, ⟨"§ 31, stk. 1", "5", 0⟩, ⟨"§ 31, stk. 1", "13", 0⟩, ⟨"§ 31, stk. 1", "16", 0⟩, ⟨"§ 31, stk. 1", "18", 0⟩, ⟨"§ 31, stk. 1", "20", 0⟩, ⟨"§ 31, stk. 1", "30", 0⟩, ⟨"§ 32, stk. 2", "4", 2⟩, ⟨"§ 32, stk. 2", "14", 0⟩, ⟨"§ 32, stk. 2", "21", 0⟩, ⟨"§ 32, stk. 2", "4", 0⟩, ⟨"§ 32, stk. 2", "15", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19950087205
