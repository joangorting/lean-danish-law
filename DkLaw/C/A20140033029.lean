import DkLaw.Basic
import DkLaw.D.A20130079729

namespace DkLaw.C.A20140033029
open DkLaw

def extRefs_A20130079729_0 : List ExtParaRef := [⟨"§ 10", "A20130079729", "3", 2⟩]
def expectedExtFaults_A20130079729_0 : List ParaFault := []
theorem ext_verified_A20130079729_0 : checkExtParaRefsTo DkLaw.D.A20130079729.law extRefs_A20130079729_0 = expectedExtFaults_A20130079729_0 := by decide +kernel

end DkLaw.C.A20140033029
