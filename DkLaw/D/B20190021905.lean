import DkLaw.Basic

namespace DkLaw.D.B20190021905
open DkLaw

def law : Law :=
  ⟨"B20190021905", "/eli/lta/2019/219", "BEKH",
   "Bekendtgørelse om Udbetaling Danmarks regnskabsføring for de regnskabsmæssige registreringer, som indgår i statsregnskabet", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 6, []⟩ (.node .leaf "3" ⟨"active", 5, []⟩ .leaf)) "4" ⟨"active", 5, []⟩ (.node (.node .leaf "5" ⟨"active", 4, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 2", "5", 0⟩, ⟨"§ 2, stk. 4", "1", 0⟩, ⟨"§ 2, stk. 6", "2", 4⟩, ⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 2", "1", 0⟩, ⟨"§ 3, stk. 3", "1", 0⟩, ⟨"§ 3, stk. 4", "3", 3⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 5", "1", 0⟩, ⟨"§ 5, stk. 1", "1", 0⟩, ⟨"§ 5, stk. 1", "4", 3⟩, ⟨"§ 5, stk. 1", "4", 4⟩, ⟨"§ 5, stk. 2", "1", 0⟩, ⟨"§ 5, stk. 4", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190021905
