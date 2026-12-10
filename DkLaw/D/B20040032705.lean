import DkLaw.Basic

namespace DkLaw.D.B20040032705
open DkLaw

def law : Law :=
  ⟨"B20040032705", "/eli/lta/2004/327", "BEKH",
   "Bekendtgørelse om ekstraordinær ændring af forskudsregistreringen for 2004 og om udsendelse af nye skattekort m.v. som følge af fremrykningen af lavere skat på arbejdsindkomst og midlertidig suspensio", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "2", 0⟩, ⟨"§ 2, stk. 2", "2", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20040032705
