import DkLaw.Basic

namespace DkLaw.D.B20220116505
open DkLaw

def law : Law :=
  ⟨"B20220116505", "/eli/lta/2022/1165", "BEKH",
   "Bekendtgørelse om visse områder i Danmark, der er åbne for løbende meddelelse af tilladelser til efterforskning og lagring af kuldioxid", "CO2-udbudsbekendtgørelsen",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 1⟩, ⟨"§ 2", "1", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220116505
