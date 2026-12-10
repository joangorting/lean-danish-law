import DkLaw.Basic

namespace DkLaw.D.B20160091805
open DkLaw

def law : Law :=
  ⟨"B20160091805", "/eli/lta/2016/918", "BEKH",
   "Bekendtgørelse om svømmebadsanlæg m.v. og disses vandkvalitet", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 4, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 5, []⟩ .leaf) "14" ⟨"active", 3, []⟩ (.node .leaf "15" ⟨"active", 5, []⟩ .leaf))) "2" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 5, []⟩ .leaf)) "6" ⟨"active", 5, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 4", "3", 0⟩, ⟨"§ 6, stk. 1", "7", 0⟩, ⟨"§ 6, stk. 2", "7", 0⟩, ⟨"§ 6, stk. 3", "4", 0⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 7, stk. 1", "2", 4⟩, ⟨"§ 9, stk. 1", "7", 2⟩, ⟨"§ 10, stk. 1", "4", 0⟩, ⟨"§ 10, stk. 2", "2", 4⟩, ⟨"§ 10, stk. 4", "10", 1⟩, ⟨"§ 13, stk. 1", "9", 1⟩, ⟨"§ 13, stk. 2", "10", 1⟩, ⟨"§ 13, stk. 2", "10", 2⟩, ⟨"§ 13, stk. 2", "10", 4⟩, ⟨"§ 13, stk. 4", "13", 3⟩, ⟨"§ 14, stk. 1", "3", 1⟩, ⟨"§ 14, stk. 1", "3", 2⟩, ⟨"§ 14, stk. 1", "3", 3⟩, ⟨"§ 14, stk. 1", "4", 0⟩, ⟨"§ 14, stk. 1", "13", 0⟩, ⟨"§ 14, stk. 1", "5", 2⟩, ⟨"§ 14, stk. 1", "5", 3⟩, ⟨"§ 14, stk. 1", "5", 4⟩, ⟨"§ 14, stk. 1", "6", 0⟩, ⟨"§ 14, stk. 1", "10", 0⟩, ⟨"§ 14, stk. 1", "11", 0⟩, ⟨"§ 14, stk. 1", "12", 1⟩, ⟨"§ 14, stk. 1", "12", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20160091805
