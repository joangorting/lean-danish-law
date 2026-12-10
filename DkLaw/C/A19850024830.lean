import DkLaw.Basic
import DkLaw.D.A20110090329

namespace DkLaw.C.A19850024830
open DkLaw

def extRefs_A20110090329_0 : List ExtParaRef := [⟨"§ 9", "A20110090329", "38", 3⟩]
def expectedExtFaults_A20110090329_0 : List ParaFault := [⟨"§ 9", "A20110090329 § 38", "missing_para"⟩]
theorem ext_verified_A20110090329_0 : checkExtParaRefsTo DkLaw.D.A20110090329.law extRefs_A20110090329_0 = expectedExtFaults_A20110090329_0 := by decide +kernel

end DkLaw.C.A19850024830
