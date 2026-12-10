import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20240039129

namespace DkLaw.C.B20150021905
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20140043329", "8", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20240039129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240039129", "8 a", 1⟩, ⟨"Indledning (hjemmel)", "A20240039129", "8 a", 2⟩, ⟨"Indledning (hjemmel)", "A20240039129", "8 a", 3⟩]
def expectedExtFaults_A20240039129_0 : List ParaFault := []
theorem ext_verified_A20240039129_0 : checkExtParaRefsTo DkLaw.D.A20240039129.law extRefs_A20240039129_0 = expectedExtFaults_A20240039129_0 := by decide +kernel

end DkLaw.C.B20150021905
