import DkLaw.Basic

namespace DkLaw.D.B20220100805
open DkLaw

def law : Law :=
  ⟨"B20220100805", "/eli/lta/2022/1008", "BEKH",
   "Bekendtgørelse om tilskud til privat skovrejsning 2022", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 4, []⟩ .leaf)) "12" ⟨"active", 5, []⟩ (.node (.node .leaf "13" ⟨"active", 5, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "15" ⟨"active", 3, []⟩ .leaf))) "16" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 6, []⟩ (.node .leaf "19" ⟨"active", 2, []⟩ .leaf)) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "20" ⟨"active", 3, []⟩ .leaf) "21" ⟨"active", 6, []⟩ (.node .leaf "22" ⟨"active", 1, []⟩ .leaf)))) "23" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 1, []⟩ .leaf) "25" ⟨"active", 2, []⟩ (.node .leaf "26" ⟨"active", 1, []⟩ .leaf)) "27" ⟨"active", 1, []⟩ (.node (.node .leaf "28" ⟨"active", 3, []⟩ .leaf) "29" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 4, []⟩ .leaf))) "30" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 7, []⟩ .leaf) "5" ⟨"active", 7, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 5, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 5, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 4", "3", 3⟩, ⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 4, stk. 4", "4", 3⟩, ⟨"§ 4, stk. 5", "4", 3⟩, ⟨"§ 4, stk. 7", "4", 1⟩, ⟨"§ 5, stk. 5", "5", 3⟩, ⟨"§ 5, stk. 5", "5", 4⟩, ⟨"§ 5, stk. 6", "5", 3⟩, ⟨"§ 5, stk. 6", "5", 4⟩, ⟨"§ 5, stk. 6", "5", 5⟩, ⟨"§ 5, stk. 7", "5", 2⟩, ⟨"§ 5, stk. 7", "5", 3⟩, ⟨"§ 5, stk. 7", "5", 4⟩, ⟨"§ 5, stk. 7", "5", 5⟩, ⟨"§ 5, stk. 7", "5", 6⟩, ⟨"§ 6, stk. 1", "18", 3⟩, ⟨"§ 7, stk. 1", "11", 0⟩, ⟨"§ 7, stk. 1", "18", 0⟩, ⟨"§ 7, stk. 1", "20", 0⟩, ⟨"§ 7, stk. 1", "3", 2⟩, ⟨"§ 7, stk. 4", "8", 0⟩, ⟨"§ 7, stk. 4", "16", 0⟩, ⟨"§ 15, stk. 1", "3", 1⟩, ⟨"§ 18, stk. 1", "19", 0⟩, ⟨"§ 18, stk. 1", "5", 0⟩, ⟨"§ 18, stk. 1", "7", 0⟩, ⟨"§ 18, stk. 1", "3", 2⟩, ⟨"§ 18, stk. 1", "7", 4⟩, ⟨"§ 18, stk. 2", "5", 3⟩, ⟨"§ 18, stk. 6", "21", 0⟩, ⟨"§ 20, stk. 3", "20", 1⟩, ⟨"§ 21, stk. 4", "18", 1⟩, ⟨"§ 21, stk. 4", "19", 1⟩, ⟨"§ 21, stk. 5", "21", 3⟩, ⟨"§ 21, stk. 6", "18", 6⟩, ⟨"§ 23", "6", 0⟩, ⟨"§ 24", "7", 0⟩, ⟨"§ 24", "16", 0⟩, ⟨"§ 24", "25", 0⟩, ⟨"§ 24", "27", 0⟩, ⟨"§ 25, stk. 1", "7", 1⟩, ⟨"§ 26", "7", 1⟩, ⟨"§ 27", "16", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220100805
