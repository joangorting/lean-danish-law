import DkLaw.Basic
import DkLaw.D.A20110090329
import DkLaw.D.A20140043329

namespace DkLaw.C.A20100066629
open DkLaw

def extRefs_A20110090329_0 : List ExtParaRef := [⟨"§ 21", "A20110090329", "62 a", 0⟩]
def expectedExtFaults_A20110090329_0 : List ParaFault := [⟨"§ 21", "A20110090329 § 62 a", "repealed_para"⟩]
theorem ext_verified_A20110090329_0 : checkExtParaRefsTo DkLaw.D.A20110090329.law extRefs_A20110090329_0 = expectedExtFaults_A20110090329_0 := by decide +kernel

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 29, stk. 2", "A20140043329", "28", 1⟩, ⟨"§ 29, stk. 2", "A20140043329", "28", 3⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

end DkLaw.C.A20100066629
