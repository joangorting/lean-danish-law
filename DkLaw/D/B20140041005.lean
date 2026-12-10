import DkLaw.Basic

namespace DkLaw.D.B20140041005
open DkLaw

def law : Law :=
  ⟨"B20140041005", "/eli/lta/2014/410", "BEKH",
   "Bekendtgørelse om fleksjobbonus", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 6, []⟩ .leaf) "2" ⟨"active", 5, []⟩ .leaf) "3" ⟨"active", 6, []⟩ (.node .leaf "4" ⟨"active", 4, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node .leaf "8" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 4", "3", 0⟩, ⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 2", "1", 0⟩, ⟨"§ 3, stk. 2", "2", 3⟩, ⟨"§ 3, stk. 2", "2", 4⟩, ⟨"§ 4, stk. 4", "2", 3⟩, ⟨"§ 4, stk. 4", "2", 4⟩, ⟨"§ 5, stk. 1", "1", 0⟩, ⟨"§ 5, stk. 1", "2", 3⟩, ⟨"§ 5, stk. 1", "2", 4⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 8, stk. 1", "1", 3⟩, ⟨"§ 8, stk. 1", "1", 0⟩, ⟨"§ 8, stk. 1", "2", 3⟩, ⟨"§ 8, stk. 1", "2", 4⟩, ⟨"§ 8, stk. 2", "3", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20140041005
