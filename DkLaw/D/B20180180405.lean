import DkLaw.Basic

namespace DkLaw.D.B20180180405
open DkLaw

def law : Law :=
  ⟨"B20180180405", "/eli/lta/2018/1804", "BEKH",
   "Bekendtgørelse om forurening og gener fra anlægget af Cityringen", "Byggepladsbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node (.node .leaf "12" ⟨"active", 3, []⟩ .leaf) "13" ⟨"active", 3, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 3, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node (.node .leaf "23" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 5, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "12", 0⟩, ⟨"§ 2", "13", 3⟩, ⟨"§ 2", "14", 0⟩, ⟨"§ 2", "19", 0⟩, ⟨"§ 4, stk. 3", "9", 1⟩, ⟨"§ 5, stk. 1", "6", 1⟩, ⟨"§ 5, stk. 1", "6", 3⟩, ⟨"§ 5, stk. 1", "7", 0⟩, ⟨"§ 5, stk. 2", "6", 1⟩, ⟨"§ 5, stk. 2", "6", 3⟩, ⟨"§ 5, stk. 2", "7", 0⟩, ⟨"§ 5, stk. 3", "6", 1⟩, ⟨"§ 5, stk. 3", "6", 3⟩, ⟨"§ 5, stk. 3", "7", 0⟩, ⟨"§ 6, stk. 1", "7", 0⟩, ⟨"§ 6, stk. 2", "5", 0⟩, ⟨"§ 6, stk. 2", "7", 0⟩, ⟨"§ 6, stk. 3", "7", 0⟩, ⟨"§ 7, stk. 1", "5", 0⟩, ⟨"§ 7, stk. 1", "6", 1⟩, ⟨"§ 7, stk. 1", "6", 2⟩, ⟨"§ 7, stk. 1", "6", 3⟩, ⟨"§ 9, stk. 1", "5", 0⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 9, stk. 2", "5", 0⟩, ⟨"§ 9, stk. 2", "7", 0⟩, ⟨"§ 10, stk. 1", "6", 1⟩, ⟨"§ 10, stk. 1", "6", 2⟩, ⟨"§ 10, stk. 1", "6", 3⟩, ⟨"§ 10, stk. 3", "5", 0⟩, ⟨"§ 11, stk. 1", "1", 0⟩, ⟨"§ 11, stk. 3", "1", 0⟩, ⟨"§ 11, stk. 4", "11", 3⟩, ⟨"§ 12, stk. 1", "11", 1⟩, ⟨"§ 12, stk. 2", "7", 0⟩, ⟨"§ 13, stk. 2", "11", 3⟩, ⟨"§ 13, stk. 2", "6", 1⟩, ⟨"§ 13, stk. 2", "6", 2⟩, ⟨"§ 13, stk. 2", "6", 3⟩, ⟨"§ 13, stk. 2", "11", 1⟩, ⟨"§ 13, stk. 2", "11", 0⟩, ⟨"§ 13, stk. 2", "12", 0⟩, ⟨"§ 13, stk. 3", "11", 1⟩, ⟨"§ 15", "11", 0⟩, ⟨"§ 15", "12", 0⟩, ⟨"§ 16", "6", 1⟩, ⟨"§ 16", "6", 2⟩, ⟨"§ 16", "6", 3⟩, ⟨"§ 16", "8", 0⟩, ⟨"§ 17", "11", 1⟩, ⟨"§ 17", "16", 0⟩, ⟨"§ 17", "6", 1⟩, ⟨"§ 17", "6", 2⟩, ⟨"§ 17", "6", 3⟩, ⟨"§ 17", "8", 0⟩, ⟨"§ 18, stk. 1", "16", 0⟩, ⟨"§ 18, stk. 1", "17", 0⟩, ⟨"§ 18, stk. 1", "6", 1⟩, ⟨"§ 18, stk. 1", "6", 2⟩, ⟨"§ 18, stk. 1", "6", 3⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 19", "6", 1⟩, ⟨"§ 19", "6", 2⟩, ⟨"§ 19", "6", 3⟩, ⟨"§ 20", "6", 1⟩, ⟨"§ 20", "6", 2⟩, ⟨"§ 20", "6", 3⟩, ⟨"§ 22, stk. 1", "5", 0⟩, ⟨"§ 22, stk. 1", "6", 0⟩, ⟨"§ 22, stk. 1", "7", 2⟩, ⟨"§ 22, stk. 1", "7", 3⟩, ⟨"§ 22, stk. 1", "8", 0⟩, ⟨"§ 22, stk. 1", "10", 0⟩, ⟨"§ 22, stk. 1", "12", 0⟩, ⟨"§ 22, stk. 1", "13", 1⟩, ⟨"§ 22, stk. 1", "13", 2⟩, ⟨"§ 22, stk. 1", "14", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20180180405
