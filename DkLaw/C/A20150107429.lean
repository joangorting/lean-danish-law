import DkLaw.Basic
import DkLaw.D.A20150083929

namespace DkLaw.C.A20150107429
open DkLaw

def extRefs_A20150083929_0 : List ExtParaRef := [⟨"§ 48, stk. 2", "A20150083929", "15", 0⟩]
def expectedExtFaults_A20150083929_0 : List ParaFault := [⟨"§ 48, stk. 2", "A20150083929 § 15", "repealed_para"⟩]
theorem ext_verified_A20150083929_0 : checkExtParaRefsTo DkLaw.D.A20150083929.law extRefs_A20150083929_0 = expectedExtFaults_A20150083929_0 := by decide +kernel

end DkLaw.C.A20150107429
