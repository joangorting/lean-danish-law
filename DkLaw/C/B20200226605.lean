import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20250015629
import DkLaw.D.A20250129429

namespace DkLaw.C.B20200226605
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 12, stk. 2", "A20140043329", "27", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20250015629_0 : List ExtParaRef := [⟨"§ 5, stk. 2", "A20250015629", "5", 1⟩]
def expectedExtFaults_A20250015629_0 : List ParaFault := []
theorem ext_verified_A20250015629_0 : checkExtParaRefsTo DkLaw.D.A20250015629.law extRefs_A20250015629_0 = expectedExtFaults_A20250015629_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 12, stk. 2", "A20250129429", "152", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

end DkLaw.C.B20200226605
