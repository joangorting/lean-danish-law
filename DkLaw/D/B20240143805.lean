import DkLaw.Basic

namespace DkLaw.D.B20240143805
open DkLaw

def law : Law :=
  ⟨"B20240143805", "/eli/lta/2024/1438", "BEKH",
   "Bekendtgørelse om almennyttige lotterier", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 5, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 3, []⟩ .leaf))) "17" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 1, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf)) "20" ⟨"active", 2, []⟩ (.node (.node .leaf "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 6, []⟩ (.node .leaf "23" ⟨"active", 2, []⟩ .leaf)))) "24" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "25" ⟨"active", 3, []⟩ .leaf) "26" ⟨"active", 2, []⟩ (.node .leaf "27" ⟨"active", 4, []⟩ .leaf)) "28" ⟨"active", 3, []⟩ (.node (.node .leaf "29" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "30" ⟨"active", 1, []⟩ .leaf))) "31" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "32" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 19", "20", 0⟩, ⟨"§ 20, stk. 1", "19", 0⟩, ⟨"§ 20, stk. 2", "4", 3⟩, ⟨"§ 20, stk. 2", "16", 2⟩, ⟨"§ 20, stk. 2", "20", 1⟩, ⟨"§ 29", "27", 0⟩, ⟨"§ 29", "28", 0⟩, ⟨"§ 30", "26", 0⟩, ⟨"§ 30", "28", 0⟩, ⟨"§ 31, stk. 1", "3", 0⟩, ⟨"§ 31, stk. 1", "4", 0⟩, ⟨"§ 31, stk. 1", "5", 1⟩, ⟨"§ 31, stk. 1", "6", 0⟩, ⟨"§ 31, stk. 1", "9", 0⟩, ⟨"§ 31, stk. 1", "12", 0⟩, ⟨"§ 31, stk. 1", "14", 0⟩, ⟨"§ 31, stk. 1", "16", 1⟩, ⟨"§ 31, stk. 1", "16", 2⟩, ⟨"§ 31, stk. 1", "17", 0⟩, ⟨"§ 31, stk. 1", "19", 0⟩, ⟨"§ 31, stk. 1", "21", 0⟩, ⟨"§ 31, stk. 1", "22", 0⟩, ⟨"§ 31, stk. 1", "23", 1⟩, ⟨"§ 31, stk. 1", "24", 0⟩, ⟨"§ 31, stk. 1", "26", 0⟩, ⟨"§ 31, stk. 1", "27", 1⟩, ⟨"§ 31, stk. 1", "27", 2⟩, ⟨"§ 31, stk. 1", "27", 3⟩, ⟨"§ 31, stk. 1", "28", 0⟩, ⟨"§ 31, stk. 1", "29", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240143805
