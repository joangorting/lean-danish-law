import DkLaw.Basic

namespace DkLaw.D.B20140085905
open DkLaw

def law : Law :=
  ⟨"B20140085905", "/eli/lta/2014/859", "BEKH",
   "Bekendtgørelse om undtagelser fra krav om autorisation for arbejder udført af forsyningsvirksomheder m.v.", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ (.node .leaf "7" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "1", 0⟩, ⟨"§ 3", "2", 0⟩, ⟨"§ 5", "4", 0⟩, ⟨"§ 6", "3", 0⟩, ⟨"§ 6", "5", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20140085905
