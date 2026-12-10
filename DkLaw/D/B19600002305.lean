import DkLaw.Basic

namespace DkLaw.D.B19600002305
open DkLaw

def law : Law :=
  ⟨"B19600002305", "/eli/lta/1960/23", "BEKH",
   "Bekendtgørelse om meddelelse af hemmeligt patent til personer m.v., der ikke er hjemmehørende i Danmark", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19600002305
