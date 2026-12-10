import DkLaw.Basic
import DkLaw.D.A20160171530
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829

namespace DkLaw.C.A20250099429
open DkLaw

def extRefs_A20160171530_0 : List ExtParaRef := [⟨"§ 52, stk. 3", "A20160171530", "3", 1⟩, ⟨"§ 52, stk. 4", "A20160171530", "21", 2⟩, ⟨"§ 52, stk. 4", "A20160171530", "21", 3⟩, ⟨"§ 52, stk. 4", "A20160171530", "21", 4⟩]
def expectedExtFaults_A20160171530_0 : List ParaFault := []
theorem ext_verified_A20160171530_0 : checkExtParaRefsTo DkLaw.D.A20160171530.law extRefs_A20160171530_0 = expectedExtFaults_A20160171530_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 60, stk. 6", "A20250129429", "78", 3⟩, ⟨"§ 65, stk. 2", "A20250129429", "78", 3⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 67, stk. 1", "A20250129829", "834", 1⟩, ⟨"§ 68, stk. 2", "A20250129829", "831", 0⟩, ⟨"§ 68, stk. 3", "A20250129829", "731", 0⟩, ⟨"§ 68, stk. 3", "A20250129829", "732", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.A20250099429
