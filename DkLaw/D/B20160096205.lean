import DkLaw.Basic

namespace DkLaw.D.B20160096205
open DkLaw

def law : Law :=
  ⟨"B20160096205", "/eli/lta/2016/962", "BEKH",
   "Bekendtgørelse om revisionsvirksomhed", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf)) "3" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 2, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 5, []⟩ .leaf) "9" ⟨"active", 5, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 4", "2", 3⟩, ⟨"§ 3, stk. 4", "3", 3⟩, ⟨"§ 5, stk. 1", "8", 0⟩, ⟨"§ 5, stk. 1", "10", 0⟩, ⟨"§ 5, stk. 1", "11", 0⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 8, stk. 4", "13", 2⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 9, stk. 4", "13", 5⟩, ⟨"§ 10, stk. 2", "8", 0⟩, ⟨"§ 11, stk. 2", "8", 0⟩, ⟨"§ 12, stk. 1", "2", 0⟩, ⟨"§ 12, stk. 1", "11", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 9, stk. 4", "§ 13, stk. 5", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20160096205
