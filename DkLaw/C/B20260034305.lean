import DkLaw.Basic
import DkLaw.D.A20240057229
import DkLaw.D.A20240061430

namespace DkLaw.C.B20260034305
open DkLaw

def extRefs_A20240057229_0 : List ExtParaRef := [⟨"§ 3, stk. 5", "A20240057229", "11 a", 8⟩]
def expectedExtFaults_A20240057229_0 : List ParaFault := []
theorem ext_verified_A20240057229_0 : checkExtParaRefsTo DkLaw.D.A20240057229.law extRefs_A20240057229_0 = expectedExtFaults_A20240057229_0 := by decide +kernel

def extRefs_A20240061430_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240061430", "3", 1⟩]
def expectedExtFaults_A20240061430_0 : List ParaFault := []
theorem ext_verified_A20240061430_0 : checkExtParaRefsTo DkLaw.D.A20240061430.law extRefs_A20240061430_0 = expectedExtFaults_A20240061430_0 := by decide +kernel

end DkLaw.C.B20260034305
