import DkLaw.Basic

namespace DkLaw.D.B20200177505
open DkLaw

def law : Law :=
  ⟨"B20200177505", "/eli/lta/2020/1775", "BEKH",
   "Bekendtgørelse om godkendt teknologisk service", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node (.node .leaf "12" ⟨"active", 3, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 2, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 3, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 7, stk. 1", "4", 0⟩, ⟨"§ 9, stk. 1", "5", 0⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 11, stk. 3", "11", 1⟩, ⟨"§ 13", "11", 1⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 19", "5", 0⟩, ⟨"§ 19", "9", 0⟩, ⟨"§ 21, stk. 3", "5", 0⟩, ⟨"§ 21, stk. 3", "8", 0⟩, ⟨"§ 21, stk. 3", "11", 0⟩, ⟨"§ 21, stk. 3", "7", 3⟩, ⟨"§ 21, stk. 3", "9", 1⟩, ⟨"§ 21, stk. 3", "9", 2⟩, ⟨"§ 21, stk. 3", "14", 0⟩, ⟨"§ 21, stk. 3", "16", 0⟩, ⟨"§ 21, stk. 3", "21", 2⟩, ⟨"§ 22, stk. 1", "7", 3⟩, ⟨"§ 22, stk. 1", "13", 0⟩, ⟨"§ 22, stk. 1", "14", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200177505
