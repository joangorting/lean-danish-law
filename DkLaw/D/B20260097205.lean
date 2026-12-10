import DkLaw.Basic

namespace DkLaw.D.B20260097205
open DkLaw

def law : Law :=
  ⟨"B20260097205", "/eli/lta/2026/972", "BEKH",
   "Bekendtgørelse om forsikring eller anden garanti til dækning af ejerens ansvar ved vragfjernelse m.v.", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 8, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "175", 0⟩, ⟨"§ 1, stk. 8", "1", 1⟩, ⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 4, stk. 1", "1", 2⟩, ⟨"§ 4, stk. 1", "1", 3⟩, ⟨"§ 4, stk. 1", "1", 4⟩, ⟨"§ 4, stk. 1", "1", 5⟩, ⟨"§ 4, stk. 1", "1", 6⟩, ⟨"§ 5", "3", 0⟩, ⟨"§ 5", "4", 0⟩, ⟨"§ 5", "1", 2⟩, ⟨"§ 5", "1", 3⟩, ⟨"§ 5", "1", 4⟩, ⟨"§ 5", "1", 5⟩, ⟨"§ 5", "1", 6⟩, ⟨"§ 6, stk. 1", "1", 0⟩, ⟨"§ 7, stk. 1", "1", 0⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 9, stk. 2", "4", 0⟩, ⟨"§ 12, stk. 2", "4", 2⟩, ⟨"§ 12, stk. 2", "1", 8⟩, ⟨"§ 13, stk. 1", "10", 2⟩, ⟨"§ 13, stk. 1", "10", 3⟩, ⟨"§ 13, stk. 1", "10", 4⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1, stk. 3", "§ 175", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260097205
