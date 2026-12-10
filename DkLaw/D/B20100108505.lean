import DkLaw.Basic

namespace DkLaw.D.B20100108505
open DkLaw

def law : Law :=
  ⟨"B20100108505", "/eli/lta/2010/1085", "BEKH",
   "Bekendtgørelse om netvirksomheders, regionale transmissionsvirksomheders og Energinet.dk’s metoder for fastsættelse af tariffer m.v.", "",
   (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 5, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 2, []⟩ (.node .leaf "7" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4", "1", 0⟩, ⟨"§ 5", "1", 0⟩, ⟨"§ 6, stk. 1", "1", 0⟩, ⟨"§ 6, stk. 1", "1", 1⟩, ⟨"§ 6, stk. 1", "1", 4⟩, ⟨"§ 6, stk. 1", "7", 2⟩, ⟨"§ 6, stk. 1", "1", 3⟩, ⟨"§ 6, stk. 1", "7", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20100108505
