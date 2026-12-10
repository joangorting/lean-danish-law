import DkLaw.Basic

namespace DkLaw.D.B19890056105
open DkLaw

def law : Law :=
  ⟨"B19890056105", "/eli/lta/1989/561", "BEKH",
   "Bekendtgørelse om godkendelse af frikommuneregulativ nr. 1 a for Nordjyllands Amtskommune om en ændring i frikommuneregulativ nr. 1 om iværksættelse og finansiering af erhvervspolitiske initiativer", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "2", 1⟩, ⟨"§ 2", "2", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19890056105
