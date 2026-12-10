import DkLaw.Basic

namespace DkLaw.D.B20200103905
open DkLaw

def law : Law :=
  ⟨"B20200103905", "/eli/lta/2020/1039", "BEKH",
   "Bekendtgørelse om tilskud til privat skovrejsning", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 6, []⟩ .leaf) "14" ⟨"active", 2, []⟩ .leaf)) "15" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 7, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf)) "19" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf))) "21" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 3, []⟩ (.node .leaf "24" ⟨"active", 1, []⟩ .leaf)) "25" ⟨"active", 1, []⟩ (.node (.node .leaf "26" ⟨"active", 5, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 6, []⟩ .leaf) "6" ⟨"active", 7, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 5, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 5, stk. 4", "5", 3⟩, ⟨"§ 5, stk. 5", "5", 3⟩, ⟨"§ 6, stk. 1", "9", 3⟩, ⟨"§ 6, stk. 1", "11", 1⟩, ⟨"§ 7", "6", 0⟩, ⟨"§ 8, stk. 4", "8", 3⟩, ⟨"§ 8, stk. 5", "8", 2⟩, ⟨"§ 8, stk. 5", "8", 3⟩, ⟨"§ 8, stk. 5", "8", 4⟩, ⟨"§ 9, stk. 3", "13", 0⟩, ⟨"§ 11, stk. 1", "9", 3⟩, ⟨"§ 11, stk. 1", "13", 0⟩, ⟨"§ 11, stk. 1", "20", 0⟩, ⟨"§ 11, stk. 1", "16", 4⟩, ⟨"§ 11, stk. 1", "3", 2⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 13, stk. 1", "14", 0⟩, ⟨"§ 13, stk. 1", "6", 0⟩, ⟨"§ 13, stk. 1", "3", 2⟩, ⟨"§ 13, stk. 1", "11", 2⟩, ⟨"§ 13, stk. 2", "5", 3⟩, ⟨"§ 13, stk. 6", "16", 0⟩, ⟨"§ 15, stk. 3", "15", 1⟩, ⟨"§ 16, stk. 6", "16", 3⟩, ⟨"§ 18", "19", 0⟩, ⟨"§ 18", "10", 0⟩, ⟨"§ 19, stk. 1", "11", 0⟩, ⟨"§ 19, stk. 1", "20", 0⟩, ⟨"§ 19, stk. 1", "22", 0⟩, ⟨"§ 19, stk. 2", "6", 0⟩, ⟨"§ 20, stk. 1", "11", 1⟩, ⟨"§ 21", "11", 1⟩, ⟨"§ 22", "11", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200103905
