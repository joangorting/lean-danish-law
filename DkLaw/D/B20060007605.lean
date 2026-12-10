import DkLaw.Basic

namespace DkLaw.D.B20060007605
open DkLaw

def law : Law :=
  ⟨"B20060007605", "/eli/lta/2006/76", "BEKH",
   "Bekendtgørelse om fratrædelsesgodtgørelse m.v.", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 5, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 7, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "2", 0⟩, ⟨"§ 1", "10", 0⟩, ⟨"§ 2, stk. 1", "2", 0⟩, ⟨"§ 2, stk. 1", "4", 0⟩, ⟨"§ 2, stk. 3", "2", 2⟩, ⟨"§ 2, stk. 4", "2", 2⟩, ⟨"§ 3, stk. 1", "2", 4⟩, ⟨"§ 4, stk. 1", "4", 2⟩, ⟨"§ 4, stk. 1", "4", 3⟩, ⟨"§ 4, stk. 1", "4", 4⟩, ⟨"§ 4, stk. 1", "4", 5⟩, ⟨"§ 5, stk. 1", "2", 0⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 6, stk. 2", "4", 0⟩, ⟨"§ 7", "4", 0⟩, ⟨"§ 7", "6", 0⟩, ⟨"§ 9, stk. 3", "2", 0⟩, ⟨"§ 9, stk. 3", "6", 0⟩, ⟨"§ 9, stk. 4", "2", 0⟩, ⟨"§ 9, stk. 4", "6", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20060007605
