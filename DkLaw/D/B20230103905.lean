import DkLaw.Basic

namespace DkLaw.D.B20230103905
open DkLaw

def law : Law :=
  ⟨"B20230103905", "/eli/lta/2023/1039", "BEKH",
   "Bekendtgørelse om tilskud til privat skovrejsning 2023", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 7, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node .leaf "14" ⟨"active", 4, []⟩ .leaf) "15" ⟨"active", 3, []⟩ (.node .leaf "16" ⟨"active", 5, []⟩ .leaf))) "17" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "18" ⟨"active", 4, []⟩ .leaf) "19" ⟨"active", 1, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf)) "20" ⟨"active", 2, []⟩ (.node (.node .leaf "21" ⟨"active", 6, []⟩ .leaf) "22" ⟨"active", 3, []⟩ (.node .leaf "23" ⟨"active", 7, []⟩ .leaf)))) "24" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "25" ⟨"active", 1, []⟩ .leaf) "26" ⟨"active", 1, []⟩ (.node .leaf "27" ⟨"active", 2, []⟩ .leaf)) "28" ⟨"active", 2, []⟩ (.node (.node .leaf "29" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 5, []⟩ (.node .leaf "30" ⟨"active", 3, []⟩ .leaf))) "31" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "32" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 4, []⟩ (.node .leaf "5" ⟨"active", 4, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 4", "3", 3⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 5, stk. 4", "9", 2⟩, ⟨"§ 6, stk. 2", "7", 0⟩, ⟨"§ 7, stk. 3", "6", 2⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 9, stk. 3", "5", 4⟩, ⟨"§ 9, stk. 4", "9", 2⟩, ⟨"§ 11, stk. 1", "21", 3⟩, ⟨"§ 12, stk. 1", "4", 1⟩, ⟨"§ 12, stk. 1", "3", 2⟩, ⟨"§ 12, stk. 5", "20", 1⟩, ⟨"§ 12, stk. 6", "13", 0⟩, ⟨"§ 12, stk. 6", "20", 0⟩, ⟨"§ 16, stk. 5", "16", 1⟩, ⟨"§ 19", "3", 1⟩, ⟨"§ 19", "4", 1⟩, ⟨"§ 21, stk. 1", "7", 0⟩, ⟨"§ 21, stk. 1", "11", 0⟩, ⟨"§ 21, stk. 1", "3", 2⟩, ⟨"§ 21, stk. 2", "12", 7⟩, ⟨"§ 21, stk. 3", "5", 3⟩, ⟨"§ 21, stk. 3", "5", 4⟩, ⟨"§ 22, stk. 1", "3", 0⟩, ⟨"§ 22, stk. 1", "4", 0⟩, ⟨"§ 22, stk. 3", "22", 1⟩, ⟨"§ 23, stk. 2", "12", 1⟩, ⟨"§ 23, stk. 3", "23", 2⟩, ⟨"§ 23, stk. 4", "9", 2⟩, ⟨"§ 23, stk. 6", "23", 2⟩, ⟨"§ 25", "11", 0⟩, ⟨"§ 26", "12", 1⟩, ⟨"§ 26", "13", 0⟩, ⟨"§ 26", "19", 0⟩, ⟨"§ 26", "20", 1⟩, ⟨"§ 27, stk. 1", "12", 1⟩, ⟨"§ 28, stk. 1", "12", 1⟩, ⟨"§ 29", "20", 1⟩, ⟨"§ 30, stk. 2", "5", 0⟩, ⟨"§ 30, stk. 2", "21", 0⟩, ⟨"§ 30, stk. 2", "22", 0⟩, ⟨"§ 30, stk. 2", "23", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230103905
