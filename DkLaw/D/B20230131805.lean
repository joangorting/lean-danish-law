import DkLaw.Basic

namespace DkLaw.D.B20230131805
open DkLaw

def law : Law :=
  ⟨"B20230131805", "/eli/lta/2023/1318", "BEKH",
   "Bekendtgørelse om Tvistighedsnævnet", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 4, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "16" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 4, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node .leaf "19" ⟨"active", 3, []⟩ .leaf)) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "20" ⟨"active", 3, []⟩ .leaf) "21" ⟨"active", 2, []⟩ .leaf))) "22" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "23" ⟨"active", 2, []⟩ .leaf) "24" ⟨"active", 8, []⟩ (.node .leaf "25" ⟨"active", 6, []⟩ .leaf)) "26" ⟨"active", 1, []⟩ (.node (.node .leaf "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 2, []⟩ (.node .leaf "29" ⟨"active", 2, []⟩ .leaf))) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 3, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 7, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "18", 0⟩, ⟨"§ 3", "24", 5⟩, ⟨"§ 7, stk. 2", "8", 4⟩, ⟨"§ 8, stk. 4", "7", 2⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 9, stk. 2", "8", 3⟩, ⟨"§ 11, stk. 2", "11", 3⟩, ⟨"§ 12", "24", 0⟩, ⟨"§ 13", "23", 0⟩, ⟨"§ 18", "3", 0⟩, ⟨"§ 22", "20", 1⟩, ⟨"§ 22", "20", 2⟩, ⟨"§ 23, stk. 2", "23", 1⟩, ⟨"§ 24, stk. 4", "24", 3⟩, ⟨"§ 24, stk. 5", "3", 0⟩, ⟨"§ 24, stk. 6", "24", 5⟩, ⟨"§ 24, stk. 8", "25", 2⟩, ⟨"§ 24, stk. 8", "25", 3⟩, ⟨"§ 24, stk. 8", "25", 4⟩, ⟨"§ 24, stk. 8", "25", 5⟩, ⟨"§ 24, stk. 8", "25", 6⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230131805
