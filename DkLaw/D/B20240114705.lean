import DkLaw.Basic

namespace DkLaw.D.B20240114705
open DkLaw

def law : Law :=
  ⟨"B20240114705", "/eli/lta/2024/1147", "BEKH",
   "Bekendtgørelse om finansiering af Danmarks Adresseregister", "",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240114705
