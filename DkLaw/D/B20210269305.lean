import DkLaw.Basic

namespace DkLaw.D.B20210269305
open DkLaw

def law : Law :=
  ⟨"B20210269305", "/eli/lta/2021/2693", "BEKH",
   "Bekendtgørelse om pas m.v.", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node .leaf "14" ⟨"active", 5, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 4, []⟩ .leaf))) "17" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "20" ⟨"active", 1, []⟩ .leaf)) "21" ⟨"active", 5, []⟩ (.node (.node .leaf "22" ⟨"active", 3, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node .leaf "24" ⟨"active", 3, []⟩ .leaf)))) "25" ⟨"active", 3, []⟩ (.node (.node (.node (.node (.node .leaf "26" ⟨"active", 1, []⟩ .leaf) "27" ⟨"active", 2, []⟩ .leaf) "28" ⟨"active", 2, []⟩ (.node .leaf "29" ⟨"active", 2, []⟩ .leaf)) "3" ⟨"active", 5, []⟩ (.node (.node .leaf "30" ⟨"active", 1, []⟩ .leaf) "31" ⟨"active", 4, []⟩ (.node .leaf "32" ⟨"active", 2, []⟩ .leaf))) "33" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "34" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 5, []⟩ (.node .leaf "5" ⟨"active", 10, []⟩ .leaf)) "6" ⟨"active", 4, []⟩ (.node (.node .leaf "7" ⟨"active", 5, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "19", 4⟩, ⟨"§ 4, stk. 4", "4", 2⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 5, stk. 5", "5", 1⟩, ⟨"§ 5, stk. 5", "5", 2⟩, ⟨"§ 5, stk. 5", "5", 3⟩, ⟨"§ 5, stk. 6", "5", 1⟩, ⟨"§ 5, stk. 9", "5", 8⟩, ⟨"§ 5, stk. 10", "25", 0⟩, ⟨"§ 5, stk. 10", "25", 3⟩, ⟨"§ 5, stk. 10", "5", 8⟩, ⟨"§ 6, stk. 1", "7", 0⟩, ⟨"§ 6, stk. 2", "7", 0⟩, ⟨"§ 6, stk. 3", "7", 2⟩, ⟨"§ 7, stk. 4", "7", 1⟩, ⟨"§ 7, stk. 4", "7", 2⟩, ⟨"§ 7, stk. 5", "7", 1⟩, ⟨"§ 7, stk. 5", "7", 2⟩, ⟨"§ 7, stk. 5", "7", 4⟩, ⟨"§ 8, stk. 1", "7", 0⟩, ⟨"§ 8, stk. 2", "7", 0⟩, ⟨"§ 10", "11", 2⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 14, stk. 2", "5", 0⟩, ⟨"§ 14, stk. 2", "13", 0⟩, ⟨"§ 14, stk. 4", "5", 0⟩, ⟨"§ 14, stk. 4", "13", 0⟩, ⟨"§ 14, stk. 5", "14", 4⟩, ⟨"§ 18", "16", 0⟩, ⟨"§ 18", "17", 0⟩, ⟨"§ 19, stk. 1", "5", 0⟩, ⟨"§ 19, stk. 3", "19", 1⟩, ⟨"§ 19, stk. 3", "19", 2⟩, ⟨"§ 19, stk. 3", "19", 4⟩, ⟨"§ 19, stk. 4", "19", 1⟩, ⟨"§ 19, stk. 4", "19", 2⟩, ⟨"§ 20", "19", 1⟩, ⟨"§ 21, stk. 5", "21", 1⟩, ⟨"§ 21, stk. 5", "21", 2⟩, ⟨"§ 21, stk. 5", "21", 3⟩, ⟨"§ 21, stk. 5", "21", 4⟩, ⟨"§ 24, stk. 3", "5", 0⟩, ⟨"§ 24, stk. 3", "13", 0⟩, ⟨"§ 25, stk. 3", "5", 0⟩, ⟨"§ 25, stk. 3", "13", 0⟩, ⟨"§ 26", "5", 1⟩, ⟨"§ 26", "5", 6⟩, ⟨"§ 26", "8", 0⟩, ⟨"§ 26", "9", 0⟩, ⟨"§ 26", "12", 0⟩, ⟨"§ 26", "16", 1⟩, ⟨"§ 26", "16", 2⟩, ⟨"§ 26", "16", 3⟩, ⟨"§ 26", "24", 1⟩, ⟨"§ 29, stk. 2", "29", 1⟩, ⟨"§ 32, stk. 1", "2", 0⟩, ⟨"§ 32, stk. 1", "31", 1⟩, ⟨"§ 32, stk. 1", "31", 2⟩, ⟨"§ 32, stk. 2", "2", 0⟩, ⟨"§ 32, stk. 2", "31", 1⟩, ⟨"§ 32, stk. 2", "31", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210269305
