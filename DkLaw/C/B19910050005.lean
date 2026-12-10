import DkLaw.Basic
import DkLaw.D.A20110090329

namespace DkLaw.C.B19910050005
open DkLaw

def extRefs_A20110090329_0 : List ExtParaRef := [⟨"§ 1", "A20110090329", "67", 1⟩, ⟨"§ 1", "A20110090329", "73 a", 4⟩, ⟨"§ 1", "A20110090329", "77", 2⟩]
def expectedExtFaults_A20110090329_0 : List ParaFault := [⟨"§ 1", "A20110090329 § 67, stk. 1", "repealed_stk"⟩, ⟨"§ 1", "A20110090329 § 73 a", "repealed_para"⟩]
theorem ext_verified_A20110090329_0 : checkExtParaRefsTo DkLaw.D.A20110090329.law extRefs_A20110090329_0 = expectedExtFaults_A20110090329_0 := by decide +kernel

end DkLaw.C.B19910050005
