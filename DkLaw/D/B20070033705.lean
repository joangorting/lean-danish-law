import DkLaw.Basic

namespace DkLaw.D.B20070033705
open DkLaw

def law : Law :=
  ⟨"B20070033705", "/eli/lta/2007/337", "BEKH",
   "Bekendtgørelse om elektronisk betalingsforvaltning af indbetalinger til offentlige myndigheder", "",
   (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 8, []⟩ (.node (.node .leaf "5" ⟨"active", 7, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 4", "4", 2⟩, ⟨"§ 4, stk. 4", "4", 3⟩, ⟨"§ 5, stk. 5", "5", 4⟩, ⟨"§ 5, stk. 6", "5", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20070033705
