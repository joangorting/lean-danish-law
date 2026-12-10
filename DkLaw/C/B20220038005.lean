import DkLaw.Basic
import DkLaw.D.A20250068129
import DkLaw.D.A20250129829

namespace DkLaw.C.B20220038005
open DkLaw

def extRefs_A20250068129_0 : List ExtParaRef := [⟨"§ 1", "A20250068129", "2", 1⟩]
def expectedExtFaults_A20250068129_0 : List ParaFault := []
theorem ext_verified_A20250068129_0 : checkExtParaRefsTo DkLaw.D.A20250068129.law extRefs_A20250068129_0 = expectedExtFaults_A20250068129_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250129829", "786 f", 3⟩, ⟨"Indledning (hjemmel)", "A20250129829", "786 j", 3⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.B20220038005
