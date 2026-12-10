import DkLaw.Basic

namespace DkLaw.D.B20190038505
open DkLaw

def law : Law :=
  ⟨"B20190038505", "/eli/lta/2019/385", "BEKH",
   "Bekendtgørelse om skelforretninger", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 5, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf)) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 3, []⟩ (.node .leaf "6" ⟨"active", 3, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 5, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "10", 0⟩, ⟨"§ 2, stk. 2", "11", 0⟩, ⟨"§ 4, stk. 2", "5", 1⟩, ⟨"§ 4, stk. 2", "5", 3⟩, ⟨"§ 5, stk. 3", "10", 2⟩, ⟨"§ 5, stk. 3", "10", 3⟩, ⟨"§ 5, stk. 3", "10", 4⟩, ⟨"§ 5, stk. 3", "11", 4⟩, ⟨"§ 6, stk. 3", "5", 1⟩, ⟨"§ 7", "6", 0⟩, ⟨"§ 9, stk. 2", "4", 1⟩, ⟨"§ 9, stk. 2", "5", 1⟩, ⟨"§ 9, stk. 4", "6", 3⟩, ⟨"§ 9, stk. 4", "9", 2⟩, ⟨"§ 11, stk. 4", "10", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190038505
