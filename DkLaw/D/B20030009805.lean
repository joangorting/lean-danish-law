import DkLaw.Basic

namespace DkLaw.D.B20030009805
open DkLaw

def law : Law :=
  ⟨"B20030009805", "/eli/lta/2003/98", "BEKH",
   "Bekendtgørelse om henlæggelse af beføjelser til Konkurrencestyrelsen vedrørende elektronisk kommunikation", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "1", 0⟩, ⟨"§ 3", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20030009805
