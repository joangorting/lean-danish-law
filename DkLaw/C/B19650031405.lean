import DkLaw.Basic
import DkLaw.D.A20090097829
import DkLaw.D.A20110090329

namespace DkLaw.C.B19650031405
open DkLaw

def extRefs_A20090097829_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20090097829", "1", 2⟩, ⟨"§ 7", "A20090097829", "4", 0⟩]
def expectedExtFaults_A20090097829_0 : List ParaFault := []
theorem ext_verified_A20090097829_0 : checkExtParaRefsTo DkLaw.D.A20090097829.law extRefs_A20090097829_0 = expectedExtFaults_A20090097829_0 := by decide +kernel

def extRefs_A20110090329_0 : List ExtParaRef := [⟨"§ 6, stk. 1", "A20110090329", "103", 0⟩]
def expectedExtFaults_A20110090329_0 : List ParaFault := [⟨"§ 6, stk. 1", "A20110090329 § 103", "missing_para"⟩]
theorem ext_verified_A20110090329_0 : checkExtParaRefsTo DkLaw.D.A20110090329.law extRefs_A20110090329_0 = expectedExtFaults_A20110090329_0 := by decide +kernel

end DkLaw.C.B19650031405
