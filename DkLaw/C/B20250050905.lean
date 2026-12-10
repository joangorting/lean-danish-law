import DkLaw.Basic
import DkLaw.D.A20240061430
import DkLaw.D.B20240044005

namespace DkLaw.C.B20250050905
open DkLaw

def extRefs_A20240061430_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240061430", "3", 1⟩]
def expectedExtFaults_A20240061430_0 : List ParaFault := []
theorem ext_verified_A20240061430_0 : checkExtParaRefsTo DkLaw.D.A20240061430.law extRefs_A20240061430_0 = expectedExtFaults_A20240061430_0 := by decide +kernel

def extRefs_B20240044005_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "B20240044005", "2", 2⟩]
def expectedExtFaults_B20240044005_0 : List ParaFault := []
theorem ext_verified_B20240044005_0 : checkExtParaRefsTo DkLaw.D.B20240044005.law extRefs_B20240044005_0 = expectedExtFaults_B20240044005_0 := by decide +kernel

end DkLaw.C.B20250050905
