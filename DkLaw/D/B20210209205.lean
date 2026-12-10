import DkLaw.Basic

namespace DkLaw.D.B20210209205
open DkLaw

def law : Law :=
  ⟨"B20210209205", "/eli/lta/2021/2092", "BEKH",
   "Bekendtgørelse om kortlægning af ekstern støj og udarbejdelse af støjhandlingsplaner", "Støjkortlægningsbekendtgørelsen",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 4, []⟩ .leaf)) "13" ⟨"active", 3, []⟩ (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 3, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "17" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "20" ⟨"active", 1, []⟩ .leaf)) "21" ⟨"active", 2, []⟩ (.node (.node .leaf "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node .leaf "24" ⟨"active", 1, []⟩ .leaf)))) "25" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "26" ⟨"active", 2, []⟩ .leaf) "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 1, []⟩ (.node .leaf "29" ⟨"active", 3, []⟩ .leaf)) "3" ⟨"active", 3, []⟩ (.node (.node .leaf "30" ⟨"active", 1, []⟩ .leaf) "31" ⟨"active", 3, []⟩ (.node .leaf "32" ⟨"active", 1, []⟩ .leaf))) "33" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "34" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "12", 3⟩, ⟨"§ 5, stk. 2", "12", 3⟩, ⟨"§ 9, stk. 3", "12", 3⟩, ⟨"§ 10", "9", 0⟩, ⟨"§ 11, stk. 1", "10", 0⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 13, stk. 3", "3", 2⟩, ⟨"§ 13, stk. 3", "5", 2⟩, ⟨"§ 13, stk. 3", "9", 3⟩, ⟨"§ 14, stk. 2", "12", 3⟩, ⟨"§ 14, stk. 3", "4", 0⟩, ⟨"§ 14, stk. 3", "6", 0⟩, ⟨"§ 17", "3", 0⟩, ⟨"§ 17", "5", 0⟩, ⟨"§ 17", "7", 0⟩, ⟨"§ 17", "9", 0⟩, ⟨"§ 18", "3", 0⟩, ⟨"§ 20", "5", 0⟩, ⟨"§ 24", "9", 0⟩, ⟨"§ 25", "4", 2⟩, ⟨"§ 25", "11", 1⟩, ⟨"§ 26, stk. 2", "26", 1⟩, ⟨"§ 29, stk. 1", "29", 2⟩, ⟨"§ 30", "29", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210209205
