import DkLaw.Basic
import DkLaw.D.A20160165830
import DkLaw.D.A20240057229

namespace DkLaw.C.B20170010805
open DkLaw

def extRefs_A20160165830_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20160165830", "8", 3⟩]
def expectedExtFaults_A20160165830_0 : List ParaFault := []
theorem ext_verified_A20160165830_0 : checkExtParaRefsTo DkLaw.D.A20160165830.law extRefs_A20160165830_0 = expectedExtFaults_A20160165830_0 := by decide +kernel

def extRefs_A20240057229_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20240057229", "47", 0⟩]
def expectedExtFaults_A20240057229_0 : List ParaFault := []
theorem ext_verified_A20240057229_0 : checkExtParaRefsTo DkLaw.D.A20240057229.law extRefs_A20240057229_0 = expectedExtFaults_A20240057229_0 := by decide +kernel

end DkLaw.C.B20170010805
