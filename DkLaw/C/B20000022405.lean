import DkLaw.Basic
import DkLaw.D.A20110090329

namespace DkLaw.C.B20000022405
open DkLaw

def extRefs_A20110090329_0 : List ExtParaRef := [⟨"§ 7", "A20110090329", "77", 3⟩, ⟨"§ 7", "A20110090329", "77", 4⟩, ⟨"§ 7", "A20110090329", "77", 5⟩, ⟨"§ 7", "A20110090329", "77", 6⟩, ⟨"§ 7", "A20110090329", "77", 7⟩]
def expectedExtFaults_A20110090329_0 : List ParaFault := []
theorem ext_verified_A20110090329_0 : checkExtParaRefsTo DkLaw.D.A20110090329.law extRefs_A20110090329_0 = expectedExtFaults_A20110090329_0 := by decide +kernel

end DkLaw.C.B20000022405
