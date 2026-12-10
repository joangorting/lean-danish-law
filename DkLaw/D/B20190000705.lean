import DkLaw.Basic

namespace DkLaw.D.B20190000705
open DkLaw

def law : Law :=
  ⟨"B20190000705", "/eli/lta/2019/7", "BEKH",
   "Bekendtgørelse om ledelse og styring af firmapensionskasser", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 3, []⟩ .leaf))) "16" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 4, []⟩ (.node .leaf "19" ⟨"active", 1, []⟩ .leaf)) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "20" ⟨"active", 5, []⟩ .leaf) "21" ⟨"active", 2, []⟩ .leaf))) "22" ⟨"active", 7, []⟩ (.node (.node (.node (.node .leaf "23" ⟨"active", 4, []⟩ .leaf) "24" ⟨"active", 5, []⟩ (.node .leaf "25" ⟨"active", 2, []⟩ .leaf)) "26" ⟨"active", 1, []⟩ (.node (.node .leaf "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 2, []⟩ (.node .leaf "29" ⟨"active", 2, []⟩ .leaf))) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 4, []⟩ .leaf) "5" ⟨"active", 3, []⟩ (.node .leaf "6" ⟨"active", 7, []⟩ .leaf)) "7" ⟨"active", 5, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 9, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "4", 0⟩, ⟨"§ 2", "5", 0⟩, ⟨"§ 2", "6", 0⟩, ⟨"§ 2", "7", 0⟩, ⟨"§ 3", "26", 0⟩, ⟨"§ 4, stk. 3", "2", 0⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 1", "5", 1⟩, ⟨"§ 6, stk. 1", "5", 2⟩, ⟨"§ 6, stk. 5", "4", 0⟩, ⟨"§ 6, stk. 7", "6", 6⟩, ⟨"§ 9, stk. 1", "4", 0⟩, ⟨"§ 9, stk. 1", "5", 0⟩, ⟨"§ 9, stk. 6", "18", 0⟩, ⟨"§ 9, stk. 8", "28", 0⟩, ⟨"§ 14", "13", 0⟩, ⟨"§ 14", "1", 3⟩, ⟨"§ 15, stk. 1", "18", 0⟩, ⟨"§ 17", "9", 6⟩, ⟨"§ 18, stk. 2", "4", 1⟩, ⟨"§ 22, stk. 1", "5", 0⟩, ⟨"§ 22, stk. 5", "6", 1⟩, ⟨"§ 23, stk. 1", "6", 1⟩, ⟨"§ 23, stk. 2", "13", 0⟩, ⟨"§ 23, stk. 3", "23", 1⟩, ⟨"§ 23, stk. 3", "23", 2⟩, ⟨"§ 24, stk. 1", "5", 0⟩, ⟨"§ 24, stk. 2", "21", 0⟩, ⟨"§ 25, stk. 1", "25", 2⟩, ⟨"§ 26", "9", 8⟩, ⟨"§ 26", "4", 0⟩, ⟨"§ 26", "5", 0⟩, ⟨"§ 26", "6", 0⟩, ⟨"§ 28, stk. 1", "2", 0⟩, ⟨"§ 28, stk. 1", "8", 0⟩, ⟨"§ 28, stk. 1", "9", 3⟩, ⟨"§ 28, stk. 1", "9", 4⟩, ⟨"§ 28, stk. 1", "9", 6⟩, ⟨"§ 28, stk. 1", "9", 7⟩, ⟨"§ 28, stk. 1", "9", 8⟩, ⟨"§ 28, stk. 1", "10", 1⟩, ⟨"§ 28, stk. 1", "10", 2⟩, ⟨"§ 28, stk. 1", "12", 0⟩, ⟨"§ 28, stk. 1", "16", 0⟩, ⟨"§ 28, stk. 1", "17", 0⟩, ⟨"§ 28, stk. 1", "18", 1⟩, ⟨"§ 28, stk. 1", "19", 0⟩, ⟨"§ 28, stk. 1", "21", 0⟩, ⟨"§ 28, stk. 1", "22", 1⟩, ⟨"§ 28, stk. 1", "22", 3⟩, ⟨"§ 28, stk. 1", "22", 4⟩, ⟨"§ 28, stk. 1", "22", 5⟩, ⟨"§ 28, stk. 1", "22", 6⟩, ⟨"§ 28, stk. 1", "22", 7⟩, ⟨"§ 28, stk. 1", "23", 0⟩, ⟨"§ 28, stk. 1", "24", 0⟩, ⟨"§ 28, stk. 1", "25", 1⟩, ⟨"§ 28, stk. 1", "26", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190000705
