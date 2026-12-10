import DkLaw.Basic

namespace DkLaw.D.B20230037305
open DkLaw

def law : Law :=
  ⟨"B20230037305", "/eli/lta/2023/373", "BEKH",
   "Bekendtgørelse om Udlændingestyrelsens kompetence til at forestå indberetning om nægtelse af indrejse og ophold og til at forestå konsultation herom på vegne af Hjemrejsestyrelsen i medfør af SIS-foro", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4", "2", 0⟩, ⟨"§ 4", "3", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230037305
