import DkLaw.Basic

namespace DkLaw.D.B20060163005
open DkLaw

def law : Law :=
  ⟨"B20060163005", "/eli/lta/2006/1630", "BEKH",
   "Bekendtgørelse om refusion af udgifter til beredskab, bekæmpelses- og saneringsforanstaltninger, samt affaldsbortskaffelse vedrørende olie- og kemikalieforurening (Strandrensningsbekendtgørelsen)", "Strandrensningsbekendtgørelsen",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 4, stk. 1", "4", 2⟩, ⟨"§ 4, stk. 1", "4", 3⟩, ⟨"§ 4, stk. 3", "3", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20060163005
