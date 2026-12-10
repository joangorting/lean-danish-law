import DkLaw.Basic
import DkLaw.D.A20210193929

namespace DkLaw.C.B20140107405
open DkLaw

def extRefs_A20210193929_0 : List ExtParaRef := [⟨"§ 1", "A20210193929", "3", 6⟩]
def expectedExtFaults_A20210193929_0 : List ParaFault := []
theorem ext_verified_A20210193929_0 : checkExtParaRefsTo DkLaw.D.A20210193929.law extRefs_A20210193929_0 = expectedExtFaults_A20210193929_0 := by decide +kernel

end DkLaw.C.B20140107405
