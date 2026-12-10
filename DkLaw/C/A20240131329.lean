import DkLaw.Basic
import DkLaw.D.A20170051129
import DkLaw.D.A20250122129
import DkLaw.D.A20260020629

namespace DkLaw.C.A20240131329
open DkLaw

def extRefs_A20170051129_0 : List ExtParaRef := [⟨"§ 14, stk. 2", "A20170051129", "26", 0⟩]
def expectedExtFaults_A20170051129_0 : List ParaFault := []
theorem ext_verified_A20170051129_0 : checkExtParaRefsTo DkLaw.D.A20170051129.law extRefs_A20170051129_0 = expectedExtFaults_A20170051129_0 := by decide +kernel

def extRefs_A20250122129_0 : List ExtParaRef := [⟨"§ 17", "A20250122129", "54", 0⟩, ⟨"§ 17", "A20250122129", "61", 0⟩]
def expectedExtFaults_A20250122129_0 : List ParaFault := []
theorem ext_verified_A20250122129_0 : checkExtParaRefsTo DkLaw.D.A20250122129.law extRefs_A20250122129_0 = expectedExtFaults_A20250122129_0 := by decide +kernel

def extRefs_A20260020629_0 : List ExtParaRef := [⟨"§ 17", "A20260020629", "39", 0⟩, ⟨"§ 17", "A20260020629", "41", 0⟩]
def expectedExtFaults_A20260020629_0 : List ParaFault := []
theorem ext_verified_A20260020629_0 : checkExtParaRefsTo DkLaw.D.A20260020629.law extRefs_A20260020629_0 = expectedExtFaults_A20260020629_0 := by decide +kernel

end DkLaw.C.A20240131329
