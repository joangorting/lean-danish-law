import DkLaw.Basic

namespace DkLaw.D.B20230014305
open DkLaw

def law : Law :=
  ⟨"B20230014305", "/eli/lta/2023/143", "BEKH",
   "Bekendtgørelse om drift af lokale aktionsgrupper i udpegede landdistrikter i perioden 2023-2027", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 4, []⟩ .leaf)) "13" ⟨"active", 5, []⟩ (.node (.node .leaf "14" ⟨"active", 5, []⟩ .leaf) "15" ⟨"active", 3, []⟩ (.node .leaf "16" ⟨"active", 3, []⟩ .leaf))) "17" ⟨"active", 5, []⟩ (.node (.node (.node (.node .leaf "18" ⟨"active", 2, []⟩ .leaf) "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "20" ⟨"active", 1, []⟩ .leaf)) "21" ⟨"active", 3, []⟩ (.node (.node .leaf "22" ⟨"active", 2, []⟩ .leaf) "23" ⟨"active", 2, []⟩ (.node .leaf "24" ⟨"active", 2, []⟩ .leaf)))) "25" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "26" ⟨"active", 3, []⟩ .leaf) "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 2, []⟩ (.node .leaf "29" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "30" ⟨"active", 5, []⟩ .leaf) "31" ⟨"active", 1, []⟩ (.node .leaf "32" ⟨"active", 2, []⟩ .leaf))) "33" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "34" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 1", "6", 0⟩, ⟨"§ 7, stk. 1", "8", 0⟩, ⟨"§ 8", "7", 2⟩, ⟨"§ 9, stk. 1", "4", 0⟩, ⟨"§ 10, stk. 2", "19", 0⟩, ⟨"§ 11, stk. 1", "10", 2⟩, ⟨"§ 11, stk. 1", "12", 0⟩, ⟨"§ 11, stk. 1", "16", 0⟩, ⟨"§ 13, stk. 1", "15", 0⟩, ⟨"§ 13, stk. 2", "12", 3⟩, ⟨"§ 13, stk. 2", "12", 4⟩, ⟨"§ 13, stk. 2", "16", 0⟩, ⟨"§ 15, stk. 2", "14", 1⟩, ⟨"§ 15, stk. 2", "14", 5⟩, ⟨"§ 15, stk. 2", "16", 0⟩, ⟨"§ 16, stk. 1", "13", 3⟩, ⟨"§ 16, stk. 1", "13", 4⟩, ⟨"§ 17, stk. 1", "10", 2⟩, ⟨"§ 18, stk. 1", "17", 1⟩, ⟨"§ 18, stk. 2", "17", 1⟩, ⟨"§ 18, stk. 2", "17", 3⟩, ⟨"§ 18, stk. 2", "17", 4⟩, ⟨"§ 19, stk. 1", "10", 2⟩, ⟨"§ 19, stk. 1", "20", 0⟩, ⟨"§ 21, stk. 1", "22", 0⟩, ⟨"§ 23, stk. 1", "24", 0⟩, ⟨"§ 23, stk. 1", "25", 0⟩, ⟨"§ 24, stk. 1", "23", 1⟩, ⟨"§ 24, stk. 2", "23", 2⟩, ⟨"§ 25, stk. 2", "25", 1⟩, ⟨"§ 30, stk. 5", "30", 1⟩, ⟨"§ 30, stk. 5", "30", 2⟩, ⟨"§ 30, stk. 5", "30", 3⟩, ⟨"§ 30, stk. 5", "30", 4⟩, ⟨"§ 31", "10", 1⟩, ⟨"§ 31", "11", 1⟩, ⟨"§ 33, stk. 1", "28", 1⟩, ⟨"§ 33, stk. 1", "28", 2⟩, ⟨"§ 33, stk. 1", "30", 2⟩, ⟨"§ 33, stk. 1", "10", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230014305
