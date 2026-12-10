import DkLaw.Basic
import DkLaw.D.A20140045929
import DkLaw.D.A20250068129

namespace DkLaw.C.B20240075605
open DkLaw

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 18, stk. 6", "A20140045929", "5", 0⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20250068129_0 : List ExtParaRef := [⟨"§ 31", "A20250068129", "76", 1⟩, ⟨"Indledning (hjemmel)", "A20250068129", "60 d", 2⟩]
def expectedExtFaults_A20250068129_0 : List ParaFault := []
theorem ext_verified_A20250068129_0 : checkExtParaRefsTo DkLaw.D.A20250068129.law extRefs_A20250068129_0 = expectedExtFaults_A20250068129_0 := by decide +kernel

end DkLaw.C.B20240075605
