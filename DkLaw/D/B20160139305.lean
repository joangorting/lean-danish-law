import DkLaw.Basic

namespace DkLaw.D.B20160139305
open DkLaw

def law : Law :=
  ⟨"B20160139305", "/eli/lta/2016/1393", "BEKH",
   "Bekendtgørelse om ledelse og styring af Arbejdsmarkedets Tillægspension", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 4, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 2, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 8, []⟩ .leaf) "17" ⟨"active", 5, []⟩ (.node .leaf "18" ⟨"active", 2, []⟩ .leaf)) "19" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "20" ⟨"active", 3, []⟩ .leaf))) "21" ⟨"active", 5, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 4, []⟩ .leaf) "23" ⟨"active", 5, []⟩ (.node .leaf "24" ⟨"active", 2, []⟩ .leaf)) "25" ⟨"active", 2, []⟩ (.node (.node .leaf "26" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 4, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 6, []⟩ (.node (.node .leaf "8" ⟨"active", 8, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "4", 0⟩, ⟨"§ 2, stk. 3", "2", 2⟩, ⟨"§ 5, stk. 1", "2", 3⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 1", "6", 0⟩, ⟨"§ 5, stk. 1", "7", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 6, stk. 1", "2", 2⟩, ⟨"§ 6, stk. 1", "4", 0⟩, ⟨"§ 6, stk. 3", "2", 0⟩, ⟨"§ 6, stk. 3", "5", 0⟩, ⟨"§ 6, stk. 3", "7", 1⟩, ⟨"§ 7, stk. 1", "6", 1⟩, ⟨"§ 7, stk. 1", "6", 2⟩, ⟨"§ 7, stk. 6", "7", 5⟩, ⟨"§ 8, stk. 1", "4", 0⟩, ⟨"§ 8, stk. 1", "6", 0⟩, ⟨"§ 8, stk. 1", "7", 0⟩, ⟨"§ 8, stk. 4", "16", 2⟩, ⟨"§ 8, stk. 6", "13", 1⟩, ⟨"§ 8, stk. 8", "14", 0⟩, ⟨"§ 8, stk. 8", "16", 0⟩, ⟨"§ 8, stk. 8", "22", 0⟩, ⟨"§ 8, stk. 8", "24", 0⟩, ⟨"§ 11, stk. 4", "1", 0⟩, ⟨"§ 12", "13", 0⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 15", "14", 0⟩, ⟨"§ 16, stk. 2", "19", 2⟩, ⟨"§ 16, stk. 2", "20", 3⟩, ⟨"§ 16, stk. 4", "19", 2⟩, ⟨"§ 16, stk. 4", "20", 3⟩, ⟨"§ 16, stk. 5", "11", 0⟩, ⟨"§ 16, stk. 8", "16", 2⟩, ⟨"§ 19, stk. 2", "16", 4⟩, ⟨"§ 20, stk. 3", "20", 1⟩, ⟨"§ 20, stk. 3", "20", 2⟩, ⟨"§ 21, stk. 1", "14", 0⟩, ⟨"§ 21, stk. 1", "13", 0⟩, ⟨"§ 21, stk. 3", "7", 1⟩, ⟨"§ 21, stk. 4", "6", 2⟩, ⟨"§ 22, stk. 1", "7", 1⟩, ⟨"§ 22, stk. 3", "22", 1⟩, ⟨"§ 22, stk. 3", "22", 2⟩, ⟨"§ 23, stk. 2", "6", 0⟩, ⟨"§ 23, stk. 3", "21", 0⟩, ⟨"§ 24, stk. 1", "24", 2⟩, ⟨"§ 24, stk. 2", "13", 1⟩, ⟨"§ 25, stk. 1", "2", 0⟩, ⟨"§ 25, stk. 1", "7", 0⟩, ⟨"§ 25, stk. 1", "8", 2⟩, ⟨"§ 25, stk. 1", "8", 3⟩, ⟨"§ 25, stk. 1", "8", 4⟩, ⟨"§ 25, stk. 1", "8", 6⟩, ⟨"§ 25, stk. 1", "8", 7⟩, ⟨"§ 25, stk. 1", "9", 0⟩, ⟨"§ 25, stk. 1", "11", 0⟩, ⟨"§ 25, stk. 1", "12", 0⟩, ⟨"§ 25, stk. 1", "13", 1⟩, ⟨"§ 25, stk. 1", "14", 0⟩, ⟨"§ 25, stk. 1", "15", 0⟩, ⟨"§ 25, stk. 1", "16", 1⟩, ⟨"§ 25, stk. 1", "17", 1⟩, ⟨"§ 25, stk. 1", "18", 1⟩, ⟨"§ 25, stk. 1", "21", 0⟩, ⟨"§ 25, stk. 1", "22", 0⟩, ⟨"§ 25, stk. 1", "23", 0⟩, ⟨"§ 25, stk. 1", "24", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20160139305
