import DkLaw.Basic

namespace DkLaw.D.B20210052305
open DkLaw

def law : Law :=
  ⟨"B20210052305", "/eli/lta/2021/523", "BEKH",
   "Bekendtgørelse for Grønland om godkendelse som adoptant", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 3, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 3, []⟩ (.node .leaf "21" ⟨"active", 4, []⟩ .leaf)) "22" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "23" ⟨"active", 3, []⟩ .leaf) "24" ⟨"active", 1, []⟩ .leaf) "25" ⟨"active", 1, []⟩ (.node .leaf "26" ⟨"active", 1, []⟩ .leaf)))) "27" ⟨"active", 4, []⟩ (.node (.node (.node (.node (.node .leaf "28" ⟨"active", 2, []⟩ .leaf) "29" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 5, []⟩ (.node .leaf "30" ⟨"active", 2, []⟩ .leaf)) "31" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "32" ⟨"active", 1, []⟩ .leaf) "33" ⟨"active", 1, []⟩ .leaf) "34" ⟨"active", 1, []⟩ (.node .leaf "35" ⟨"active", 1, []⟩ .leaf))) "36" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "37" ⟨"active", 1, []⟩ .leaf) "38" ⟨"active", 3, []⟩ .leaf) "39" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "8", 0⟩, ⟨"§ 3, stk. 2", "9", 0⟩, ⟨"§ 3, stk. 4", "7", 2⟩, ⟨"§ 3, stk. 5", "2", 1⟩, ⟨"§ 3, stk. 5", "3", 3⟩, ⟨"§ 3, stk. 5", "3", 4⟩, ⟨"§ 6, stk. 1", "7", 0⟩, ⟨"§ 6, stk. 1", "9", 0⟩, ⟨"§ 6, stk. 1", "6", 2⟩, ⟨"§ 7, stk. 1", "2", 1⟩, ⟨"§ 12", "7", 0⟩, ⟨"§ 12", "9", 0⟩, ⟨"§ 13", "27", 0⟩, ⟨"§ 14", "2", 1⟩, ⟨"§ 15", "2", 1⟩, ⟨"§ 15", "26", 0⟩, ⟨"§ 15", "27", 0⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 20, stk. 1", "18", 0⟩, ⟨"§ 20, stk. 1", "19", 0⟩, ⟨"§ 20, stk. 2", "16", 0⟩, ⟨"§ 21, stk. 3", "18", 0⟩, ⟨"§ 21, stk. 3", "20", 0⟩, ⟨"§ 22", "27", 0⟩, ⟨"§ 22", "18", 0⟩, ⟨"§ 22", "20", 0⟩, ⟨"§ 23, stk. 1", "18", 1⟩, ⟨"§ 23, stk. 2", "19", 0⟩, ⟨"§ 23, stk. 2", "21", 0⟩, ⟨"§ 23, stk. 3", "23", 1⟩, ⟨"§ 23, stk. 3", "23", 2⟩, ⟨"§ 26", "15", 0⟩, ⟨"§ 27, stk. 2", "27", 1⟩, ⟨"§ 28, stk. 1", "11", 0⟩, ⟨"§ 28, stk. 1", "14", 0⟩, ⟨"§ 29", "2", 1⟩, ⟨"§ 33", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210052305
