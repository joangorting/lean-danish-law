import DkLaw.Basic

namespace DkLaw.D.B20150171405
open DkLaw

def law : Law :=
  ⟨"B20150171405", "/eli/lta/2015/1714", "BEKH",
   "Bekendtgørelse om trikinundersøgelse af kød", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 4, []⟩ .leaf)) "15" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node (.node .leaf "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf))) "20" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 5, []⟩ (.node .leaf "23" ⟨"active", 2, []⟩ .leaf)) "24" ⟨"active", 3, []⟩ (.node (.node .leaf "25" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 5", "3", 1⟩, ⟨"§ 6, stk. 2", "3", 1⟩, ⟨"§ 6, stk. 3", "3", 1⟩, ⟨"§ 7", "12", 0⟩, ⟨"§ 8, stk. 1", "12", 0⟩, ⟨"§ 9, stk. 1", "12", 0⟩, ⟨"§ 10, stk. 1", "12", 0⟩, ⟨"§ 13", "12", 0⟩, ⟨"§ 16", "21", 0⟩, ⟨"§ 17, stk. 1", "21", 0⟩, ⟨"§ 17, stk. 2", "21", 0⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 18", "7", 0⟩, ⟨"§ 18", "8", 0⟩, ⟨"§ 18", "10", 0⟩, ⟨"§ 18", "21", 0⟩, ⟨"§ 19, stk. 1", "21", 0⟩, ⟨"§ 19, stk. 2", "21", 0⟩, ⟨"§ 20, stk. 1", "21", 0⟩, ⟨"§ 21, stk. 2", "17", 0⟩, ⟨"§ 21, stk. 2", "19", 0⟩, ⟨"§ 21, stk. 2", "20", 1⟩, ⟨"§ 22, stk. 1", "16", 0⟩, ⟨"§ 22, stk. 2", "17", 1⟩, ⟨"§ 22, stk. 3", "20", 1⟩, ⟨"§ 22, stk. 4", "20", 2⟩, ⟨"§ 22, stk. 5", "17", 2⟩, ⟨"§ 22, stk. 5", "18", 0⟩, ⟨"§ 22, stk. 5", "19", 0⟩, ⟨"§ 23, stk. 1", "21", 2⟩, ⟨"§ 24, stk. 1", "3", 2⟩, ⟨"§ 24, stk. 1", "4", 1⟩, ⟨"§ 24, stk. 1", "4", 2⟩, ⟨"§ 24, stk. 1", "5", 0⟩, ⟨"§ 24, stk. 1", "6", 0⟩, ⟨"§ 24, stk. 1", "7", 0⟩, ⟨"§ 24, stk. 1", "12", 0⟩, ⟨"§ 24, stk. 1", "14", 1⟩, ⟨"§ 24, stk. 1", "15", 0⟩, ⟨"§ 24, stk. 1", "21", 1⟩, ⟨"§ 24, stk. 1", "21", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20150171405
