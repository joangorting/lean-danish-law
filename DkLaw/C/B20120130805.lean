import DkLaw.Basic
import DkLaw.D.A20140087929

namespace DkLaw.C.B20120130805
open DkLaw

def extRefs_A20140087929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20140087929", "7 a", 2⟩]
def expectedExtFaults_A20140087929_0 : List ParaFault := []
theorem ext_verified_A20140087929_0 : checkExtParaRefsTo DkLaw.D.A20140087929.law extRefs_A20140087929_0 = expectedExtFaults_A20140087929_0 := by decide +kernel

end DkLaw.C.B20120130805
