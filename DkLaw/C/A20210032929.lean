import DkLaw.Basic
import DkLaw.D.A20160171530
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829

namespace DkLaw.C.A20210032929
open DkLaw

def extRefs_A20160171530_0 : List ExtParaRef := [⟨"§ 4 a, stk. 2", "A20160171530", "21", 2⟩, ⟨"§ 4 a, stk. 2", "A20160171530", "21", 3⟩, ⟨"§ 4 a, stk. 2", "A20160171530", "21", 4⟩]
def expectedExtFaults_A20160171530_0 : List ParaFault := []
theorem ext_verified_A20160171530_0 : checkExtParaRefsTo DkLaw.D.A20160171530.law extRefs_A20160171530_0 = expectedExtFaults_A20160171530_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 12 a, stk. 2", "A20250129429", "78", 3⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 9, stk. 1", "A20250129829", "175", 0⟩, ⟨"§ 10, stk. 2", "A20250129829", "175", 0⟩, ⟨"§ 11, stk. 2", "A20250129829", "996", 0⟩, ⟨"§ 11, stk. 2", "A20250129829", "995", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.A20210032929
