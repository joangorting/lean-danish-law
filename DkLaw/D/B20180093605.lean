import DkLaw.Basic

namespace DkLaw.D.B20180093605
open DkLaw

def law : Law :=
  ⟨"B20180093605", "/eli/lta/2018/936", "BEKH",
   "Bekendtgørelse om klage, herunder i personalesager, og delegering af udnævnelses- og afskedigelseskompetence i Skatteministeriet", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 3, []⟩ .leaf) "5" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "1", 2⟩, ⟨"§ 3", "2", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20180093605
