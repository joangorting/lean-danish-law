import DkLaw.Basic
import DkLaw.D.A20110090329

namespace DkLaw.C.B19940034205
open DkLaw

def extRefs_A20110090329_0 : List ExtParaRef := [⟨"§ 2, stk. 4", "A20110090329", "15", 0⟩]
def expectedExtFaults_A20110090329_0 : List ParaFault := [⟨"§ 2, stk. 4", "A20110090329 § 15", "repealed_para"⟩]
theorem ext_verified_A20110090329_0 : checkExtParaRefsTo DkLaw.D.A20110090329.law extRefs_A20110090329_0 = expectedExtFaults_A20110090329_0 := by decide +kernel

end DkLaw.C.B19940034205
