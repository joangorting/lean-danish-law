import DkLaw.Basic
import DkLaw.D.A20250129829
import DkLaw.D.A20260011829

namespace DkLaw.C.B20050110905
open DkLaw

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 2", "A20250129829", "755", 1⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 2", "A20260011829", "53", 0⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

end DkLaw.C.B20050110905
