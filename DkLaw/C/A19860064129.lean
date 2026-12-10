import DkLaw.Basic
import DkLaw.D.A20160109829
import DkLaw.D.A20250129829

namespace DkLaw.C.A19860064129
open DkLaw

def extRefs_A20160109829_0 : List ExtParaRef := [⟨"§ 78", "A20160109829", "3", 0⟩]
def expectedExtFaults_A20160109829_0 : List ParaFault := []
theorem ext_verified_A20160109829_0 : checkExtParaRefsTo DkLaw.D.A20160109829.law extRefs_A20160109829_0 = expectedExtFaults_A20160109829_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 27, stk. 1", "A20250129829", "694", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.A19860064129
