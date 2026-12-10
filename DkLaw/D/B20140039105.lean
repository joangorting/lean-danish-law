import DkLaw.Basic

namespace DkLaw.D.B20140039105
open DkLaw

def law : Law :=
  ⟨"B20140039105", "/eli/lta/2014/391", "BEKH",
   "Bekendtgørelse om særlige kvalifikationskrav m.m. til personel i passagerskibe", "Passagerskibsbekendtgørelsen",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 5, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 3, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 8, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 8, stk. 1", "2", 0⟩, ⟨"§ 8, stk. 1", "5", 0⟩, ⟨"§ 8, stk. 1", "6", 0⟩, ⟨"§ 8, stk. 2", "2", 0⟩, ⟨"§ 8, stk. 2", "6", 0⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 9, stk. 2", "2", 0⟩, ⟨"§ 9, stk. 2", "3", 0⟩, ⟨"§ 9, stk. 2", "4", 0⟩, ⟨"§ 9, stk. 4", "2", 0⟩, ⟨"§ 9, stk. 4", "3", 0⟩, ⟨"§ 9, stk. 4", "6", 0⟩, ⟨"§ 9, stk. 5", "7", 0⟩, ⟨"§ 9, stk. 6", "2", 0⟩, ⟨"§ 9, stk. 6", "4", 0⟩, ⟨"§ 9, stk. 6", "6", 0⟩, ⟨"§ 9, stk. 7", "3", 0⟩, ⟨"§ 9, stk. 7", "5", 0⟩, ⟨"§ 9, stk. 7", "6", 0⟩, ⟨"§ 9, stk. 8", "9", 1⟩, ⟨"§ 13, stk. 1", "10", 0⟩, ⟨"§ 13, stk. 1", "2", 0⟩, ⟨"§ 13, stk. 1", "7", 0⟩, ⟨"§ 13, stk. 3", "13", 2⟩, ⟨"§ 13, stk. 5", "13", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20140039105
