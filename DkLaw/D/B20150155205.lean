import DkLaw.Basic

namespace DkLaw.D.B20150155205
open DkLaw

def law : Law :=
  ⟨"B20150155205", "/eli/lta/2015/1552", "BEKH",
   "Bekendtgørelse om fiskeredskaber (bundgarn mv.) i saltvand", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "15" ⟨"active", 2, []⟩ .leaf))) "16" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 5, []⟩ (.node .leaf "19" ⟨"active", 3, []⟩ .leaf)) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 1, []⟩ .leaf))) "22" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "24" ⟨"active", 2, []⟩ (.node .leaf "25" ⟨"active", 1, []⟩ .leaf)) "26" ⟨"active", 2, []⟩ (.node (.node .leaf "27" ⟨"active", 3, []⟩ .leaf) "28" ⟨"active", 2, []⟩ .leaf)) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 3, []⟩ .leaf) "5" ⟨"active", 3, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "11", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 4, stk. 3", "3", 2⟩, ⟨"§ 5, stk. 3", "17", 0⟩, ⟨"§ 5, stk. 3", "24", 0⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 6, stk. 2", "17", 0⟩, ⟨"§ 6, stk. 2", "23", 0⟩, ⟨"§ 8, stk. 1", "9", 0⟩, ⟨"§ 8, stk. 1", "15", 0⟩, ⟨"§ 8, stk. 2", "9", 0⟩, ⟨"§ 8, stk. 2", "15", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 10, stk. 1", "9", 1⟩, ⟨"§ 11, stk. 1", "9", 0⟩, ⟨"§ 11, stk. 1", "10", 0⟩, ⟨"§ 12, stk. 1", "9", 0⟩, ⟨"§ 12, stk. 1", "10", 0⟩, ⟨"§ 15, stk. 1", "9", 0⟩, ⟨"§ 15, stk. 1", "14", 0⟩, ⟨"§ 18, stk. 1", "18", 2⟩, ⟨"§ 18, stk. 3", "18", 1⟩, ⟨"§ 18, stk. 3", "18", 4⟩, ⟨"§ 21", "18", 0⟩, ⟨"§ 24, stk. 2", "17", 0⟩, ⟨"§ 24, stk. 2", "18", 0⟩, ⟨"§ 24, stk. 2", "19", 0⟩, ⟨"§ 26, stk. 1", "5", 1⟩, ⟨"§ 26, stk. 1", "18", 1⟩, ⟨"§ 26, stk. 1", "14", 2⟩, ⟨"§ 26, stk. 1", "15", 1⟩, ⟨"§ 26, stk. 1", "19", 4⟩, ⟨"§ 27, stk. 1", "1", 1⟩, ⟨"§ 27, stk. 1", "2", 0⟩, ⟨"§ 27, stk. 1", "3", 0⟩, ⟨"§ 27, stk. 1", "4", 1⟩, ⟨"§ 27, stk. 1", "4", 2⟩, ⟨"§ 27, stk. 1", "5", 1⟩, ⟨"§ 27, stk. 1", "5", 2⟩, ⟨"§ 27, stk. 1", "6", 1⟩, ⟨"§ 27, stk. 1", "7", 0⟩, ⟨"§ 27, stk. 1", "9", 0⟩, ⟨"§ 27, stk. 1", "14", 0⟩, ⟨"§ 27, stk. 1", "16", 0⟩, ⟨"§ 27, stk. 1", "18", 2⟩, ⟨"§ 27, stk. 1", "18", 3⟩, ⟨"§ 27, stk. 1", "19", 3⟩, ⟨"§ 27, stk. 3", "6", 0⟩, ⟨"§ 27, stk. 3", "9", 0⟩, ⟨"§ 27, stk. 3", "14", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 26, stk. 1", "§ 19, stk. 4", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20150155205
