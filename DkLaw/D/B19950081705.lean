import DkLaw.Basic

namespace DkLaw.D.B19950081705
open DkLaw

def law : Law :=
  ⟨"B19950081705", "/eli/lta/1995/817", "BEKH",
   "Bekendtgørelse om forsøg med hyrevogne i busbaner på strækningen mellem Christiansborg Slotsplads og Christmas Møllers Plads i København", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19950081705
