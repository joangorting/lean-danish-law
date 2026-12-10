import DkLaw.Basic
import DkLaw.D.A20190076629

namespace DkLaw.C.B20260093205
open DkLaw

def extRefs_A20190076629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20190076629", "45", 2⟩]
def expectedExtFaults_A20190076629_0 : List ParaFault := []
theorem ext_verified_A20190076629_0 : checkExtParaRefsTo DkLaw.D.A20190076629.law extRefs_A20190076629_0 = expectedExtFaults_A20190076629_0 := by decide +kernel

end DkLaw.C.B20260093205
