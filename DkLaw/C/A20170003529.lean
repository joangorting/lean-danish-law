import DkLaw.Basic
import DkLaw.D.A20160171530
import DkLaw.D.A20250129829

namespace DkLaw.C.A20170003529
open DkLaw

def extRefs_A20160171530_0 : List ExtParaRef := [⟨"§ 10 a, stk. 1", "A20160171530", "3", 1⟩, ⟨"§ 10 a, stk. 2", "A20160171530", "21", 2⟩, ⟨"§ 10 a, stk. 2", "A20160171530", "21", 3⟩, ⟨"§ 10 a, stk. 2", "A20160171530", "21", 4⟩]
def expectedExtFaults_A20160171530_0 : List ParaFault := []
theorem ext_verified_A20160171530_0 : checkExtParaRefsTo DkLaw.D.A20160171530.law extRefs_A20160171530_0 = expectedExtFaults_A20160171530_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 18, stk. 6", "A20250129829", "895", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.A20170003529
