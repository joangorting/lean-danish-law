import DkLaw.Basic

namespace DkLaw.D.B19860065005
open DkLaw

def law : Law :=
  ⟨"B19860065005", "/eli/lta/1986/650", "BEKH",
   "Bekendtgørelse om godkendelse af frikommuneregulativ nr. 1 for Nordjyllands amtskommune om iværksættelse og finansiering af erhvervspolitiske initiativer", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 0⟩, ⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 2", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19860065005
