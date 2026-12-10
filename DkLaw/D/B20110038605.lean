import DkLaw.Basic

namespace DkLaw.D.B20110038605
open DkLaw

def law : Law :=
  ⟨"B20110038605", "/eli/lta/2011/386", "BEKH",
   "Bekendtgørelse om bekæmpelse af skadegørere hos honningbier og avlede humlebier", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 4, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node (.node .leaf "23" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 4, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 1", "6", 0⟩, ⟨"§ 5, stk. 1", "1", 0⟩, ⟨"§ 5, stk. 1", "2", 0⟩, ⟨"§ 5, stk. 1", "3", 0⟩, ⟨"§ 5, stk. 1", "6", 2⟩, ⟨"§ 5, stk. 1", "7", 1⟩, ⟨"§ 5, stk. 1", "7", 3⟩, ⟨"§ 5, stk. 1", "8", 0⟩, ⟨"§ 5, stk. 1", "9", 0⟩, ⟨"§ 5, stk. 1", "10", 0⟩, ⟨"§ 5, stk. 1", "12", 1⟩, ⟨"§ 5, stk. 1", "13", 1⟩, ⟨"§ 5, stk. 1", "14", 1⟩, ⟨"§ 5, stk. 2", "4", 1⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 7, stk. 1", "4", 0⟩, ⟨"§ 7, stk. 1", "13", 0⟩, ⟨"§ 7, stk. 1", "14", 0⟩, ⟨"§ 7, stk. 3", "6", 2⟩, ⟨"§ 8, stk. 1", "4", 0⟩, ⟨"§ 11, stk. 1", "10", 1⟩, ⟨"§ 11, stk. 2", "10", 1⟩, ⟨"§ 11, stk. 2", "10", 2⟩, ⟨"§ 12, stk. 1", "10", 1⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 15, stk. 1", "10", 1⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 15, stk. 3", "15", 1⟩, ⟨"§ 17", "1", 0⟩, ⟨"§ 17", "2", 0⟩, ⟨"§ 17", "7", 0⟩, ⟨"§ 17", "11", 0⟩, ⟨"§ 17", "13", 0⟩, ⟨"§ 17", "15", 0⟩, ⟨"§ 20, stk. 1", "1", 0⟩, ⟨"§ 20, stk. 1", "2", 0⟩, ⟨"§ 20, stk. 1", "3", 0⟩, ⟨"§ 20, stk. 1", "7", 1⟩, ⟨"§ 20, stk. 1", "7", 3⟩, ⟨"§ 20, stk. 1", "8", 0⟩, ⟨"§ 20, stk. 1", "9", 0⟩, ⟨"§ 20, stk. 1", "10", 0⟩, ⟨"§ 20, stk. 1", "12", 1⟩, ⟨"§ 20, stk. 1", "13", 1⟩, ⟨"§ 20, stk. 1", "14", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20110038605
