import DkLaw.Basic
import DkLaw.D.A20250129829
import DkLaw.D.A20260068129

namespace DkLaw.C.B20260061005
open DkLaw

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 4", "A20250129829", "834", 1⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260068129_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20260068129", "10 c", 0⟩, ⟨"Indledning (hjemmel)", "A20260068129", "7 a", 6⟩, ⟨"Indledning (hjemmel)", "A20260068129", "10 d", 1⟩]
def expectedExtFaults_A20260068129_0 : List ParaFault := []
theorem ext_verified_A20260068129_0 : checkExtParaRefsTo DkLaw.D.A20260068129.law extRefs_A20260068129_0 = expectedExtFaults_A20260068129_0 := by decide +kernel

end DkLaw.C.B20260061005
