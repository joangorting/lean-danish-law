import DkLaw.Basic
import DkLaw.D.A20110090329

namespace DkLaw.C.B19910066605
open DkLaw

def extRefs_A20110090329_0 : List ExtParaRef := [⟨"§ 8, stk. 4", "A20110090329", "62 c", 1⟩]
def expectedExtFaults_A20110090329_0 : List ParaFault := [⟨"§ 8, stk. 4", "A20110090329 § 62 c", "missing_para"⟩]
theorem ext_verified_A20110090329_0 : checkExtParaRefsTo DkLaw.D.A20110090329.law extRefs_A20110090329_0 = expectedExtFaults_A20110090329_0 := by decide +kernel

end DkLaw.C.B19910066605
