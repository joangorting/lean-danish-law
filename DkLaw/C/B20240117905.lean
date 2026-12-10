import DkLaw.Basic
import DkLaw.D.A20230024230

namespace DkLaw.C.B20240117905
open DkLaw

def extRefs_A20230024230_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230024230", "2", 0⟩, ⟨"Indledning (hjemmel)", "A20230024230", "4", 0⟩, ⟨"Indledning (hjemmel)", "A20230024230", "6", 1⟩]
def expectedExtFaults_A20230024230_0 : List ParaFault := []
theorem ext_verified_A20230024230_0 : checkExtParaRefsTo DkLaw.D.A20230024230.law extRefs_A20230024230_0 = expectedExtFaults_A20230024230_0 := by decide +kernel

end DkLaw.C.B20240117905
