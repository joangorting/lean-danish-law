import DkLaw.Basic
import DkLaw.D.A20190077729

namespace DkLaw.C.B20260022005
open DkLaw

def extRefs_A20190077729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20190077729", "2", 0⟩]
def expectedExtFaults_A20190077729_0 : List ParaFault := []
theorem ext_verified_A20190077729_0 : checkExtParaRefsTo DkLaw.D.A20190077729.law extRefs_A20190077729_0 = expectedExtFaults_A20190077729_0 := by decide +kernel

end DkLaw.C.B20260022005
