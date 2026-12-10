import DkLaw.Basic
import DkLaw.D.A20240039129
import DkLaw.D.A20240039629

namespace DkLaw.C.A20260073029
open DkLaw

def extRefs_A20240039129_0 : List ExtParaRef := [⟨"§ 18 a", "A20240039129", "4", 1⟩, ⟨"§ 18 a", "A20240039129", "4 b", 1⟩, ⟨"§ 24, stk. 1", "A20240039129", "3 a", 0⟩]
def expectedExtFaults_A20240039129_0 : List ParaFault := []
theorem ext_verified_A20240039129_0 : checkExtParaRefsTo DkLaw.D.A20240039129.law extRefs_A20240039129_0 = expectedExtFaults_A20240039129_0 := by decide +kernel

def extRefs_A20240039629_0 : List ExtParaRef := [⟨"§ 18 b", "A20240039629", "3 a", 0⟩]
def expectedExtFaults_A20240039629_0 : List ParaFault := [⟨"§ 18 b", "A20240039629 § 3 a", "missing_para"⟩]
theorem ext_verified_A20240039629_0 : checkExtParaRefsTo DkLaw.D.A20240039629.law extRefs_A20240039629_0 = expectedExtFaults_A20240039629_0 := by decide +kernel

end DkLaw.C.A20260073029
