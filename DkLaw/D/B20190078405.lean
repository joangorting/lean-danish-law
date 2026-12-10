import DkLaw.Basic

namespace DkLaw.D.B20190078405
open DkLaw

def law : Law :=
  ⟨"B20190078405", "/eli/lta/2019/784", "BEKH",
   "Bekendtgørelse om tilskud til fælles indsatser fiskeri", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 11, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 5, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 4, []⟩ .leaf))) "16" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 7, []⟩ .leaf) "18" ⟨"active", 7, []⟩ (.node .leaf "19" ⟨"active", 4, []⟩ .leaf)) "2" ⟨"active", 2, []⟩ (.node (.node .leaf "20" ⟨"active", 6, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node .leaf "22" ⟨"active", 2, []⟩ .leaf)))) "23" ⟨"active", 6, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 1, []⟩ .leaf) "25" ⟨"active", 2, []⟩ (.node .leaf "26" ⟨"active", 1, []⟩ .leaf)) "27" ⟨"active", 2, []⟩ (.node (.node .leaf "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))) "30" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 7, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 2, stk. 2", "1", 0⟩, ⟨"§ 4", "5", 0⟩, ⟨"§ 7, stk. 5", "7", 4⟩, ⟨"§ 8", "4", 0⟩, ⟨"§ 8", "7", 0⟩, ⟨"§ 8", "14", 0⟩, ⟨"§ 9, stk. 1", "1", 1⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 9, stk. 3", "10", 0⟩, ⟨"§ 10, stk. 1", "1", 0⟩, ⟨"§ 10, stk. 2", "1", 0⟩, ⟨"§ 10, stk. 3", "1", 0⟩, ⟨"§ 10, stk. 4", "10", 2⟩, ⟨"§ 10, stk. 4", "10", 3⟩, ⟨"§ 10, stk. 5", "9", 2⟩, ⟨"§ 10, stk. 5", "10", 2⟩, ⟨"§ 10, stk. 5", "10", 3⟩, ⟨"§ 10, stk. 7", "9", 1⟩, ⟨"§ 10, stk. 8", "9", 1⟩, ⟨"§ 11, stk. 1", "9", 0⟩, ⟨"§ 11, stk. 2", "10", 0⟩, ⟨"§ 11, stk. 2", "7", 2⟩, ⟨"§ 12, stk. 1", "4", 0⟩, ⟨"§ 12, stk. 1", "1", 0⟩, ⟨"§ 12, stk. 1", "19", 0⟩, ⟨"§ 14", "16", 1⟩, ⟨"§ 14", "7", 2⟩, ⟨"§ 15, stk. 3", "15", 2⟩, ⟨"§ 16, stk. 2", "15", 0⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 16, stk. 3", "15", 0⟩, ⟨"§ 17, stk. 4", "10", 0⟩, ⟨"§ 17, stk. 6", "7", 7⟩, ⟨"§ 17, stk. 7", "20", 1⟩, ⟨"§ 18, stk. 3", "22", 0⟩, ⟨"§ 18, stk. 5", "22", 0⟩, ⟨"§ 20, stk. 1", "1", 0⟩, ⟨"§ 20, stk. 1", "12", 0⟩, ⟨"§ 20, stk. 5", "20", 3⟩, ⟨"§ 22, stk. 1", "23", 1⟩, ⟨"§ 22, stk. 1", "23", 2⟩, ⟨"§ 22, stk. 1", "8", 0⟩, ⟨"§ 22, stk. 1", "9", 2⟩, ⟨"§ 22, stk. 1", "15", 0⟩, ⟨"§ 22, stk. 1", "12", 0⟩, ⟨"§ 22, stk. 2", "15", 0⟩, ⟨"§ 23, stk. 3", "12", 1⟩, ⟨"§ 23, stk. 3", "22", 1⟩, ⟨"§ 23, stk. 4", "10", 0⟩, ⟨"§ 24", "19", 0⟩, ⟨"§ 25, stk. 1", "20", 3⟩, ⟨"§ 26", "24", 0⟩, ⟨"§ 26", "25", 0⟩, ⟨"§ 28", "12", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190078405
