import DkLaw.Basic
import DkLaw.D.A20230024230

namespace DkLaw.C.B20260049705
open DkLaw

def extRefs_A20230024230_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230024230", "1", 0⟩, ⟨"Indledning (hjemmel)", "A20230024230", "4", 0⟩, ⟨"Indledning (hjemmel)", "A20230024230", "5", 0⟩, ⟨"Indledning (hjemmel)", "A20230024230", "6", 0⟩]
def expectedExtFaults_A20230024230_0 : List ParaFault := []
theorem ext_verified_A20230024230_0 : checkExtParaRefsTo DkLaw.D.A20230024230.law extRefs_A20230024230_0 = expectedExtFaults_A20230024230_0 := by decide +kernel

end DkLaw.C.B20260049705
