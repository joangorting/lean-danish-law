import DkLaw.Basic

namespace DkLaw.D.B20160048505
open DkLaw

def law : Law :=
  ⟨"B20160048505", "/eli/lta/2016/485", "BEKH",
   "Bekendtgørelse om slæbning af køretøjer", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 6, []⟩ .leaf) "16" ⟨"active", 5, []⟩ .leaf) "17" ⟨"active", 7, []⟩ (.node (.node .leaf "18" ⟨"active", 4, []⟩ .leaf) "19" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 3, []⟩ (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 7, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 10, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "6", 5⟩, ⟨"§ 3, stk. 2", "15", 0⟩, ⟨"§ 5", "3", 0⟩, ⟨"§ 5", "6", 0⟩, ⟨"§ 5", "13", 0⟩, ⟨"§ 5", "16", 0⟩, ⟨"§ 5", "19", 0⟩, ⟨"§ 6, stk. 3", "16", 3⟩, ⟨"§ 12, stk. 1", "8", 2⟩, ⟨"§ 14, stk. 1", "9", 0⟩, ⟨"§ 14, stk. 1", "11", 0⟩, ⟨"§ 16, stk. 1", "15", 3⟩, ⟨"§ 16, stk. 2", "15", 2⟩, ⟨"§ 16, stk. 3", "6", 3⟩, ⟨"§ 17, stk. 3", "8", 0⟩, ⟨"§ 17, stk. 5", "15", 1⟩, ⟨"§ 17, stk. 5", "16", 2⟩, ⟨"§ 17, stk. 5", "16", 3⟩, ⟨"§ 17, stk. 6", "17", 1⟩, ⟨"§ 18, stk. 3", "18", 1⟩, ⟨"§ 18, stk. 3", "18", 2⟩, ⟨"§ 20, stk. 1", "14", 1⟩, ⟨"§ 20, stk. 2", "20", 1⟩, ⟨"§ 21, stk. 1", "1", 2⟩, ⟨"§ 21, stk. 1", "1", 3⟩, ⟨"§ 21, stk. 1", "3", 1⟩, ⟨"§ 21, stk. 1", "4", 2⟩, ⟨"§ 21, stk. 1", "4", 3⟩, ⟨"§ 21, stk. 1", "4", 4⟩, ⟨"§ 21, stk. 1", "4", 5⟩, ⟨"§ 21, stk. 1", "4", 6⟩, ⟨"§ 21, stk. 1", "4", 7⟩, ⟨"§ 21, stk. 1", "5", 0⟩, ⟨"§ 21, stk. 1", "6", 0⟩, ⟨"§ 21, stk. 1", "11", 0⟩, ⟨"§ 21, stk. 1", "12", 1⟩, ⟨"§ 21, stk. 1", "14", 1⟩, ⟨"§ 21, stk. 1", "15", 1⟩, ⟨"§ 21, stk. 1", "15", 2⟩, ⟨"§ 21, stk. 1", "15", 3⟩, ⟨"§ 21, stk. 1", "15", 6⟩, ⟨"§ 21, stk. 1", "15", 4⟩, ⟨"§ 21, stk. 1", "17", 0⟩, ⟨"§ 21, stk. 1", "19", 0⟩, ⟨"§ 22, stk. 2", "4", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20160048505
