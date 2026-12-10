import DkLaw.Basic

namespace DkLaw.D.B20200132305
open DkLaw

def law : Law :=
  ⟨"B20200132305", "/eli/lta/2020/1323", "BEKH",
   "Bekendtgørelse om tilskud til rydning af tilgroede arealer og forberedelse til afgræsning", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 5, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 4, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 4, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "16" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 4, []⟩ .leaf) "18" ⟨"active", 3, []⟩ (.node .leaf "19" ⟨"active", 2, []⟩ .leaf)) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "20" ⟨"active", 9, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node .leaf "22" ⟨"active", 1, []⟩ .leaf)))) "23" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 1, []⟩ .leaf) "25" ⟨"active", 2, []⟩ (.node .leaf "26" ⟨"active", 1, []⟩ .leaf)) "27" ⟨"active", 1, []⟩ (.node (.node .leaf "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))) "30" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "31" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 7, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 4⟩, ⟨"§ 5, stk. 6", "2", 0⟩, ⟨"§ 7, stk. 3", "2", 0⟩, ⟨"§ 7, stk. 4", "2", 0⟩, ⟨"§ 8", "2", 0⟩, ⟨"§ 9", "13", 0⟩, ⟨"§ 9", "15", 0⟩, ⟨"§ 9", "7", 0⟩, ⟨"§ 9", "8", 0⟩, ⟨"§ 10, stk. 1", "10", 3⟩, ⟨"§ 10, stk. 1", "10", 4⟩, ⟨"§ 10, stk. 1", "10", 5⟩, ⟨"§ 11, stk. 2", "2", 0⟩, ⟨"§ 11, stk. 2", "12", 1⟩, ⟨"§ 11, stk. 2", "7", 4⟩, ⟨"§ 12, stk. 1", "16", 0⟩, ⟨"§ 12, stk. 1", "20", 1⟩, ⟨"§ 12, stk. 1", "20", 2⟩, ⟨"§ 12, stk. 1", "20", 3⟩, ⟨"§ 12, stk. 1", "20", 4⟩, ⟨"§ 12, stk. 1", "20", 6⟩, ⟨"§ 12, stk. 3", "2", 0⟩, ⟨"§ 12, stk. 3", "12", 1⟩, ⟨"§ 12, stk. 4", "2", 0⟩, ⟨"§ 13, stk. 1", "2", 0⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 14, stk. 1", "2", 0⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 14, stk. 3", "2", 0⟩, ⟨"§ 15", "13", 1⟩, ⟨"§ 15", "14", 1⟩, ⟨"§ 16, stk. 1", "2", 0⟩, ⟨"§ 16, stk. 2", "2", 0⟩, ⟨"§ 17, stk. 1", "2", 0⟩, ⟨"§ 17, stk. 2", "2", 0⟩, ⟨"§ 18, stk. 1", "7", 0⟩, ⟨"§ 18, stk. 1", "8", 0⟩, ⟨"§ 19, stk. 1", "2", 0⟩, ⟨"§ 19, stk. 1", "11", 1⟩, ⟨"§ 19, stk. 2", "4", 1⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 20, stk. 1", "2", 0⟩, ⟨"§ 20, stk. 1", "14", 3⟩, ⟨"§ 20, stk. 4", "2", 2⟩, ⟨"§ 20, stk. 4", "14", 3⟩, ⟨"§ 22", "11", 0⟩, ⟨"§ 23, stk. 1", "12", 0⟩, ⟨"§ 23, stk. 1", "24", 0⟩, ⟨"§ 23, stk. 1", "29", 0⟩, ⟨"§ 23, stk. 2", "7", 0⟩, ⟨"§ 23, stk. 2", "8", 0⟩, ⟨"§ 24", "12", 1⟩, ⟨"§ 25, stk. 1", "20", 6⟩, ⟨"§ 26", "24", 0⟩, ⟨"§ 26", "25", 1⟩, ⟨"§ 26", "25", 2⟩, ⟨"§ 26", "24", 4⟩, ⟨"§ 28", "12", 1⟩, ⟨"§ 29", "12", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 20, stk. 4", "§ 2, stk. 2", "stk_out_of_range"⟩, ⟨"§ 26", "§ 24, stk. 4", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200132305
