import DkLaw.Basic
import DkLaw.D.A20160171530
import DkLaw.D.A20170012629

namespace DkLaw.C.A20240007229
open DkLaw

def extRefs_A20160171530_0 : List ExtParaRef := [⟨"§ 15, stk. 1", "A20160171530", "3", 1⟩, ⟨"§ 17, stk. 2", "A20160171530", "21", 2⟩, ⟨"§ 17, stk. 2", "A20160171530", "21", 3⟩, ⟨"§ 17, stk. 2", "A20160171530", "21", 4⟩]
def expectedExtFaults_A20160171530_0 : List ParaFault := []
theorem ext_verified_A20160171530_0 : checkExtParaRefsTo DkLaw.D.A20160171530.law extRefs_A20160171530_0 = expectedExtFaults_A20160171530_0 := by decide +kernel

def extRefs_A20170012629_0 : List ExtParaRef := [⟨"§ 5, stk. 2", "A20170012629", "6", 0⟩, ⟨"§ 5, stk. 2", "A20170012629", "39", 4⟩]
def expectedExtFaults_A20170012629_0 : List ParaFault := []
theorem ext_verified_A20170012629_0 : checkExtParaRefsTo DkLaw.D.A20170012629.law extRefs_A20170012629_0 = expectedExtFaults_A20170012629_0 := by decide +kernel

end DkLaw.C.A20240007229
