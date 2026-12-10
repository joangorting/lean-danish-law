import DkLaw.Basic

namespace DkLaw.D.B20230050605
open DkLaw

def law : Law :=
  ⟨"B20230050605", "/eli/lta/2023/506", "BEKH",
   "Bekendtgørelse om tilskud m.v. til institutioner for erhvervsrettet uddannelse m.v.", "IEU-tilskudsbekendtgørelsen",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 6, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 6, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 8, []⟩ (.node (.node .leaf "14" ⟨"active", 8, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 3, []⟩ .leaf))) "17" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 3, []⟩ (.node .leaf "2" ⟨"active", 2, []⟩ .leaf)) "20" ⟨"active", 2, []⟩ (.node (.node .leaf "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node .leaf "23" ⟨"active", 4, []⟩ .leaf)))) "24" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "25" ⟨"active", 1, []⟩ .leaf) "26" ⟨"active", 1, []⟩ (.node .leaf "27" ⟨"active", 2, []⟩ .leaf)) "28" ⟨"active", 2, []⟩ (.node (.node .leaf "29" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 5, []⟩ (.node .leaf "30" ⟨"active", 1, []⟩ .leaf))) "31" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "32" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 5", "1", 3⟩, ⟨"§ 1, stk. 5", "1", 4⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 9, stk. 3", "10", 3⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 9, stk. 4", "1", 5⟩, ⟨"§ 9, stk. 4", "9", 1⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 10, stk. 4", "1", 5⟩, ⟨"§ 11, stk. 4", "1", 5⟩, ⟨"§ 13, stk. 3", "7", 0⟩, ⟨"§ 13, stk. 3", "8", 0⟩, ⟨"§ 13, stk. 4", "2", 1⟩, ⟨"§ 13, stk. 4", "13", 3⟩, ⟨"§ 13, stk. 6", "1", 5⟩, ⟨"§ 13, stk. 7", "1", 5⟩, ⟨"§ 14, stk. 2", "2", 1⟩, ⟨"§ 14, stk. 3", "1", 5⟩, ⟨"§ 14, stk. 5", "14", 3⟩, ⟨"§ 14, stk. 6", "1", 5⟩, ⟨"§ 14, stk. 7", "1", 5⟩, ⟨"§ 16, stk. 1", "2", 0⟩, ⟨"§ 16, stk. 1", "14", 0⟩, ⟨"§ 17", "1", 0⟩, ⟨"§ 17", "6", 0⟩, ⟨"§ 19, stk. 2", "17", 0⟩, ⟨"§ 20, stk. 1", "20", 2⟩, ⟨"§ 20, stk. 2", "20", 1⟩, ⟨"§ 23, stk. 3", "25", 0⟩, ⟨"§ 23, stk. 3", "28", 0⟩, ⟨"§ 23, stk. 3", "23", 1⟩, ⟨"§ 24", "23", 1⟩, ⟨"§ 24", "23", 2⟩, ⟨"§ 24", "23", 3⟩, ⟨"§ 24", "23", 4⟩, ⟨"§ 25", "23", 3⟩, ⟨"§ 28, stk. 1", "23", 2⟩, ⟨"§ 28, stk. 1", "8", 2⟩, ⟨"§ 29", "23", 3⟩, ⟨"§ 30", "26", 0⟩, ⟨"§ 30", "29", 0⟩, ⟨"§ 31, stk. 1", "26", 0⟩, ⟨"§ 31, stk. 1", "29", 0⟩, ⟨"§ 31, stk. 1", "27", 0⟩, ⟨"§ 31, stk. 1", "30", 0⟩, ⟨"§ 31, stk. 2", "26", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230050605
