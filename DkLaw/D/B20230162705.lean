import DkLaw.Basic

namespace DkLaw.D.B20230162705
open DkLaw

def law : Law :=
  ⟨"B20230162705", "/eli/lta/2023/1627", "BEKH",
   "Bekendtgørelse om ansvarsforsikring for motordrevne køretøjer mv.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 4, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "16" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node .leaf "19" ⟨"active", 2, []⟩ .leaf)) "2" ⟨"active", 2, []⟩ (.node (.node .leaf "20" ⟨"active", 5, []⟩ .leaf) "21" ⟨"active", 9, []⟩ (.node .leaf "22" ⟨"active", 1, []⟩ .leaf)))) "23" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 5, []⟩ .leaf) "25" ⟨"active", 5, []⟩ (.node .leaf "26" ⟨"active", 2, []⟩ .leaf)) "27" ⟨"active", 3, []⟩ (.node (.node .leaf "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 3, []⟩ .leaf))) "30" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "31" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 4, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 6, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "8", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 7, stk. 1", "1", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 8, stk. 4", "7", 1⟩, ⟨"§ 8, stk. 4", "7", 2⟩, ⟨"§ 8, stk. 5", "8", 1⟩, ⟨"§ 9, stk. 1", "8", 1⟩, ⟨"§ 9, stk. 2", "8", 1⟩, ⟨"§ 9, stk. 4", "8", 1⟩, ⟨"§ 9, stk. 4", "8", 2⟩, ⟨"§ 10", "5", 3⟩, ⟨"§ 10", "5", 4⟩, ⟨"§ 10", "8", 0⟩, ⟨"§ 11", "5", 0⟩, ⟨"§ 11", "10", 0⟩, ⟨"§ 14, stk. 2", "13", 4⟩, ⟨"§ 16, stk. 1", "17", 0⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 16, stk. 3", "19", 0⟩, ⟨"§ 16, stk. 3", "21", 0⟩, ⟨"§ 17, stk. 2", "16", 0⟩, ⟨"§ 18", "16", 0⟩, ⟨"§ 20, stk. 1", "19", 1⟩, ⟨"§ 20, stk. 1", "16", 0⟩, ⟨"§ 20, stk. 2", "20", 1⟩, ⟨"§ 20, stk. 3", "20", 1⟩, ⟨"§ 20, stk. 3", "20", 2⟩, ⟨"§ 21, stk. 5", "21", 4⟩, ⟨"§ 21, stk. 6", "21", 2⟩, ⟨"§ 21, stk. 6", "21", 3⟩, ⟨"§ 21, stk. 6", "21", 4⟩, ⟨"§ 21, stk. 7", "21", 2⟩, ⟨"§ 21, stk. 7", "21", 3⟩, ⟨"§ 21, stk. 7", "21", 4⟩, ⟨"§ 21, stk. 8", "21", 1⟩, ⟨"§ 21, stk. 8", "21", 2⟩, ⟨"§ 21, stk. 8", "21", 3⟩, ⟨"§ 24, stk. 4", "24", 3⟩, ⟨"§ 24, stk. 5", "24", 1⟩, ⟨"§ 24, stk. 5", "24", 2⟩, ⟨"§ 24, stk. 5", "24", 3⟩, ⟨"§ 24, stk. 5", "24", 4⟩, ⟨"§ 25, stk. 2", "29", 0⟩, ⟨"§ 25, stk. 3", "25", 2⟩, ⟨"§ 26, stk. 1", "27", 0⟩, ⟨"§ 26, stk. 1", "28", 0⟩, ⟨"§ 26, stk. 1", "25", 2⟩, ⟨"§ 26, stk. 2", "24", 4⟩, ⟨"§ 28", "27", 0⟩, ⟨"§ 30, stk. 1", "16", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230162705
