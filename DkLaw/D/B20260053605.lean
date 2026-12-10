import DkLaw.Basic

namespace DkLaw.D.B20260053605
open DkLaw

def law : Law :=
  ⟨"B20260053605", "/eli/lta/2026/536", "BEKH",
   "Bekendtgørelse om genopretningsplaner for pengeinstitutter, realkreditinstitutter, et skibsfinansieringsinstitut og fondsmæglerselskaber", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 6, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 7, []⟩ .leaf)) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 4, []⟩ .leaf) "5" ⟨"active", 6, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 4", "5", 2⟩, ⟨"§ 2, stk. 6", "5", 2⟩, ⟨"§ 2, stk. 7", "2", 2⟩, ⟨"§ 2, stk. 7", "2", 3⟩, ⟨"§ 2, stk. 7", "2", 4⟩, ⟨"§ 2, stk. 7", "2", 5⟩, ⟨"§ 2, stk. 7", "2", 6⟩, ⟨"§ 11, stk. 2", "2", 2⟩, ⟨"§ 11, stk. 3", "2", 3⟩, ⟨"§ 11, stk. 4", "2", 4⟩, ⟨"§ 11, stk. 4", "2", 5⟩, ⟨"§ 11, stk. 5", "2", 2⟩, ⟨"§ 11, stk. 5", "2", 3⟩, ⟨"§ 11, stk. 5", "11", 3⟩, ⟨"§ 11, stk. 6", "11", 1⟩, ⟨"§ 11, stk. 6", "11", 2⟩, ⟨"§ 11, stk. 6", "11", 3⟩, ⟨"§ 12, stk. 1", "2", 1⟩, ⟨"§ 12, stk. 1", "4", 0⟩, ⟨"§ 12, stk. 1", "5", 1⟩, ⟨"§ 12, stk. 1", "5", 3⟩, ⟨"§ 12, stk. 1", "6", 0⟩, ⟨"§ 12, stk. 1", "10", 0⟩, ⟨"§ 12, stk. 1", "11", 1⟩, ⟨"§ 12, stk. 1", "11", 2⟩, ⟨"§ 12, stk. 1", "11", 3⟩, ⟨"§ 12, stk. 1", "11", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260053605
