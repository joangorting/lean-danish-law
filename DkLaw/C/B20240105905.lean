import DkLaw.Basic
import DkLaw.D.A20150021729

namespace DkLaw.C.B20240105905
open DkLaw

def extRefs_A20150021729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20150021729", "1", 5⟩]
def expectedExtFaults_A20150021729_0 : List ParaFault := []
theorem ext_verified_A20150021729_0 : checkExtParaRefsTo DkLaw.D.A20150021729.law extRefs_A20150021729_0 = expectedExtFaults_A20150021729_0 := by decide +kernel

end DkLaw.C.B20240105905
