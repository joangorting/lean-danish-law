import DkLaw.Basic
import DkLaw.D.A20240116129
import DkLaw.D.A20240116629
import DkLaw.D.A20250129429

namespace DkLaw.C.A20240108829
open DkLaw

def extRefs_A20240116129_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20240116129", "2", 0⟩]
def expectedExtFaults_A20240116129_0 : List ParaFault := []
theorem ext_verified_A20240116129_0 : checkExtParaRefsTo DkLaw.D.A20240116129.law extRefs_A20240116129_0 = expectedExtFaults_A20240116129_0 := by decide +kernel

def extRefs_A20240116629_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20240116629", "2", 0⟩]
def expectedExtFaults_A20240116629_0 : List ParaFault := []
theorem ext_verified_A20240116629_0 : checkExtParaRefsTo DkLaw.D.A20240116629.law extRefs_A20240116629_0 = expectedExtFaults_A20240116629_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20250129429", "23", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

end DkLaw.C.A20240108829
