import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20250125029
import DkLaw.D.A20250129429
import DkLaw.D.A20260089629

namespace DkLaw.C.A20240104529
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 7, stk. 2", "A20140043329", "3", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20250125029_0 : List ExtParaRef := [⟨"§ 38 a, stk. 3", "A20250125029", "11", 0⟩, ⟨"§ 38 a, stk. 5", "A20250125029", "18", 0⟩]
def expectedExtFaults_A20250125029_0 : List ParaFault := []
theorem ext_verified_A20250125029_0 : checkExtParaRefsTo DkLaw.D.A20250125029.law extRefs_A20250125029_0 = expectedExtFaults_A20250125029_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 40, stk. 4", "A20250129429", "71", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 27", "A20260089629", "37", 3⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.A20240104529
