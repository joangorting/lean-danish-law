import DkLaw.Basic

namespace DkLaw.D.B20250080605
open DkLaw

def law : Law :=
  ⟨"B20250080605", "/eli/lta/2025/806", "BEKH",
   "Bekendtgørelse om tilskud til individuelle varmepumper ved skrotning af olie-, træpille- eller gasfyr", "Skrotningsordningen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 5, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 4, []⟩ (.node .leaf "15" ⟨"active", 2, []⟩ .leaf))) "16" ⟨"active", 6, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 5, []⟩ (.node .leaf "19" ⟨"active", 4, []⟩ .leaf)) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "20" ⟨"active", 3, []⟩ .leaf) "21" ⟨"active", 1, []⟩ .leaf))) "22" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "23" ⟨"active", 4, []⟩ .leaf) "24" ⟨"active", 3, []⟩ (.node .leaf "25" ⟨"active", 2, []⟩ .leaf)) "26" ⟨"active", 2, []⟩ (.node (.node .leaf "27" ⟨"active", 2, []⟩ .leaf) "28" ⟨"active", 3, []⟩ .leaf)) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 4, []⟩ .leaf) "5" ⟨"active", 4, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 4, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "1", 2⟩, ⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 5, stk. 3", "12", 2⟩, ⟨"§ 6, stk. 2", "7", 0⟩, ⟨"§ 7, stk. 2", "23", 3⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 8, stk. 1", "8", 2⟩, ⟨"§ 8, stk. 2", "9", 0⟩, ⟨"§ 8, stk. 2", "22", 0⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 9", "8", 1⟩, ⟨"§ 9", "8", 2⟩, ⟨"§ 10", "8", 4⟩, ⟨"§ 11, stk. 1", "4", 0⟩, ⟨"§ 11, stk. 1", "5", 0⟩, ⟨"§ 11, stk. 4", "11", 3⟩, ⟨"§ 12, stk. 1", "11", 5⟩, ⟨"§ 12, stk. 2", "5", 4⟩, ⟨"§ 12, stk. 2", "11", 5⟩, ⟨"§ 14, stk. 1", "6", 0⟩, ⟨"§ 14, stk. 1", "13", 0⟩, ⟨"§ 14, stk. 1", "14", 2⟩, ⟨"§ 14, stk. 1", "14", 3⟩, ⟨"§ 14, stk. 1", "14", 4⟩, ⟨"§ 14, stk. 2", "3", 0⟩, ⟨"§ 14, stk. 3", "14", 1⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 16, stk. 4", "24", 1⟩, ⟨"§ 16, stk. 4", "16", 3⟩, ⟨"§ 16, stk. 5", "16", 3⟩, ⟨"§ 16, stk. 6", "16", 1⟩, ⟨"§ 17, stk. 1", "16", 1⟩, ⟨"§ 17, stk. 1", "4", 0⟩, ⟨"§ 18, stk. 2", "20", 1⟩, ⟨"§ 18, stk. 3", "11", 1⟩, ⟨"§ 18, stk. 3", "5", 1⟩, ⟨"§ 18, stk. 4", "11", 1⟩, ⟨"§ 18, stk. 4", "5", 1⟩, ⟨"§ 18, stk. 5", "11", 1⟩, ⟨"§ 19, stk. 1", "20", 0⟩, ⟨"§ 24, stk. 1", "15", 1⟩, ⟨"§ 24, stk. 1", "16", 5⟩, ⟨"§ 24, stk. 2", "24", 1⟩, ⟨"§ 27, stk. 1", "11", 0⟩, ⟨"§ 27, stk. 1", "15", 0⟩, ⟨"§ 27, stk. 1", "16", 0⟩, ⟨"§ 27, stk. 1", "20", 0⟩, ⟨"§ 27, stk. 1", "23", 3⟩, ⟨"§ 27, stk. 1", "23", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250080605
