import DkLaw.Basic

namespace DkLaw.D.B20240087905
open DkLaw

def law : Law :=
  ⟨"B20240087905", "/eli/lta/2024/879", "BEKH",
   "Bekendtgørelse om sundhedspersoners tilknytning til lægemiddelvirksomheder, medicovirksomheder, virksomheder, der fremstiller, importerer eller distribuerer visse produkter uden et medicinsk formål, o", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 3, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 3, []⟩ .leaf) "18" ⟨"active", 2, []⟩ (.node (.node .leaf "19" ⟨"active", 5, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf))) "20" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 4, []⟩ .leaf) "22" ⟨"active", 2, []⟩ .leaf) "23" ⟨"active", 2, []⟩ (.node (.node .leaf "24" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 5, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "11", 0⟩, ⟨"§ 8", "4", 0⟩, ⟨"§ 8", "7", 0⟩, ⟨"§ 9, stk. 1", "1", 0⟩, ⟨"§ 9, stk. 1", "3", 0⟩, ⟨"§ 9, stk. 1", "10", 0⟩, ⟨"§ 9, stk. 1", "13", 0⟩, ⟨"§ 9, stk. 2", "5", 0⟩, ⟨"§ 9, stk. 2", "7", 0⟩, ⟨"§ 9, stk. 3", "4", 0⟩, ⟨"§ 9, stk. 3", "7", 0⟩, ⟨"§ 9, stk. 3", "5", 0⟩, ⟨"§ 9, stk. 5", "4", 0⟩, ⟨"§ 9, stk. 5", "7", 0⟩, ⟨"§ 9, stk. 5", "9", 1⟩, ⟨"§ 10, stk. 1", "1", 0⟩, ⟨"§ 10, stk. 1", "3", 0⟩, ⟨"§ 10, stk. 1", "11", 0⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 11, stk. 3", "11", 1⟩, ⟨"§ 12, stk. 3", "12", 2⟩, ⟨"§ 13", "1", 0⟩, ⟨"§ 13", "3", 0⟩, ⟨"§ 13", "10", 0⟩, ⟨"§ 14, stk. 3", "14", 2⟩, ⟨"§ 15", "1", 0⟩, ⟨"§ 15", "3", 0⟩, ⟨"§ 15", "16", 0⟩, ⟨"§ 16, stk. 3", "13", 0⟩, ⟨"§ 17, stk. 1", "10", 0⟩, ⟨"§ 17, stk. 1", "16", 0⟩, ⟨"§ 18, stk. 1", "4", 0⟩, ⟨"§ 18, stk. 1", "7", 0⟩, ⟨"§ 20, stk. 1", "19", 0⟩, ⟨"§ 22, stk. 1", "9", 1⟩, ⟨"§ 22, stk. 1", "11", 0⟩, ⟨"§ 22, stk. 1", "19", 1⟩, ⟨"§ 22, stk. 1", "19", 2⟩, ⟨"§ 22, stk. 1", "19", 3⟩, ⟨"§ 22, stk. 1", "19", 4⟩, ⟨"§ 22, stk. 1", "20", 1⟩, ⟨"§ 22, stk. 1", "20", 2⟩, ⟨"§ 22, stk. 1", "20", 3⟩, ⟨"§ 22, stk. 1", "21", 0⟩, ⟨"§ 22, stk. 1", "20", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240087905
