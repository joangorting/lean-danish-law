import DkLaw.Basic

namespace DkLaw.D.B20150123905
open DkLaw

def law : Law :=
  ⟨"B20150123905", "/eli/lta/2015/1239", "BEKH",
   "Bekendtgørelse for Færøerne om god skik for finansielle virksomheder", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 7, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 4, []⟩ .leaf)) "15" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf)) "19" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf))) "21" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 3, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node .leaf "24" ⟨"active", 2, []⟩ .leaf)) "25" ⟨"active", 2, []⟩ (.node (.node .leaf "26" ⟨"active", 2, []⟩ .leaf) "27" ⟨"active", 2, []⟩ .leaf)) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 4, []⟩ .leaf) "5" ⟨"active", 3, []⟩ (.node .leaf "6" ⟨"active", 5, []⟩ .leaf)) "7" ⟨"active", 4, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "4", 4⟩, ⟨"§ 1, stk. 2", "5", 0⟩, ⟨"§ 1, stk. 2", "20", 0⟩, ⟨"§ 1, stk. 3", "3", 0⟩, ⟨"§ 1, stk. 3", "4", 1⟩, ⟨"§ 1, stk. 3", "4", 2⟩, ⟨"§ 1, stk. 3", "4", 3⟩, ⟨"§ 1, stk. 3", "7", 0⟩, ⟨"§ 1, stk. 3", "9", 0⟩, ⟨"§ 1, stk. 4", "6", 3⟩, ⟨"§ 1, stk. 4", "6", 4⟩, ⟨"§ 1, stk. 4", "10", 2⟩, ⟨"§ 1, stk. 5", "2", 1⟩, ⟨"§ 1, stk. 6", "14", 0⟩, ⟨"§ 1, stk. 6", "15", 0⟩, ⟨"§ 1, stk. 6", "19", 0⟩, ⟨"§ 7, stk. 2", "2", 0⟩, ⟨"§ 7, stk. 2", "14", 0⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 9, stk. 2", "8", 0⟩, ⟨"§ 14, stk. 1", "10", 3⟩, ⟨"§ 14, stk. 2", "7", 3⟩, ⟨"§ 14, stk. 3", "14", 2⟩, ⟨"§ 15, stk. 1", "14", 2⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 24, stk. 1", "5", 0⟩, ⟨"§ 26, stk. 1", "24", 1⟩, ⟨"§ 26, stk. 1", "4", 0⟩, ⟨"§ 26, stk. 1", "5", 1⟩, ⟨"§ 26, stk. 1", "5", 2⟩, ⟨"§ 26, stk. 1", "21", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20150123905
