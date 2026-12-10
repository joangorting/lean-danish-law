import DkLaw.Basic

namespace DkLaw.D.B20160138905
open DkLaw

def law : Law :=
  ⟨"B20160138905", "/eli/lta/2016/1389", "BEKH",
   "Bekendtgørelse om ledelse og styring af Lønmodtagernes Dyrtidsfond", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 3, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 5, []⟩ .leaf) "19" ⟨"active", 4, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 4, []⟩ .leaf) "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node (.node .leaf "23" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 6, []⟩ (.node (.node .leaf "8" ⟨"active", 7, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 1", "2", 1⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 1", "6", 0⟩, ⟨"§ 5, stk. 1", "7", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 6, stk. 1", "2", 2⟩, ⟨"§ 6, stk. 1", "4", 0⟩, ⟨"§ 6, stk. 3", "2", 0⟩, ⟨"§ 6, stk. 3", "5", 0⟩, ⟨"§ 6, stk. 3", "7", 1⟩, ⟨"§ 7, stk. 1", "6", 1⟩, ⟨"§ 7, stk. 1", "6", 2⟩, ⟨"§ 7, stk. 6", "7", 5⟩, ⟨"§ 8, stk. 1", "4", 0⟩, ⟨"§ 8, stk. 1", "6", 0⟩, ⟨"§ 8, stk. 1", "7", 0⟩, ⟨"§ 8, stk. 5", "13", 1⟩, ⟨"§ 8, stk. 7", "14", 0⟩, ⟨"§ 8, stk. 7", "19", 0⟩, ⟨"§ 8, stk. 7", "22", 0⟩, ⟨"§ 11, stk. 4", "1", 0⟩, ⟨"§ 12", "13", 0⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 15", "14", 0⟩, ⟨"§ 18, stk. 1", "14", 0⟩, ⟨"§ 18, stk. 1", "13", 0⟩, ⟨"§ 18, stk. 3", "7", 1⟩, ⟨"§ 18, stk. 4", "6", 2⟩, ⟨"§ 19, stk. 1", "7", 1⟩, ⟨"§ 19, stk. 3", "19", 1⟩, ⟨"§ 19, stk. 3", "19", 2⟩, ⟨"§ 20, stk. 2", "6", 0⟩, ⟨"§ 20, stk. 3", "18", 0⟩, ⟨"§ 21, stk. 1", "21", 2⟩, ⟨"§ 21, stk. 2", "13", 1⟩, ⟨"§ 22, stk. 1", "2", 0⟩, ⟨"§ 22, stk. 1", "7", 0⟩, ⟨"§ 22, stk. 1", "8", 2⟩, ⟨"§ 22, stk. 1", "8", 3⟩, ⟨"§ 22, stk. 1", "8", 4⟩, ⟨"§ 22, stk. 1", "14", 0⟩, ⟨"§ 22, stk. 1", "16", 0⟩, ⟨"§ 22, stk. 1", "17", 0⟩, ⟨"§ 22, stk. 1", "18", 0⟩, ⟨"§ 22, stk. 1", "19", 0⟩, ⟨"§ 22, stk. 1", "20", 0⟩, ⟨"§ 22, stk. 1", "21", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20160138905
