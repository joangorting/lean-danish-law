import DkLaw.Basic
import DkLaw.D.A20140045929
import DkLaw.D.A20260020629
import DkLaw.D.A20260097629

namespace DkLaw.C.A20240100229
open DkLaw

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 10, stk. 4", "A20140045929", "5", 0⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20260020629_0 : List ExtParaRef := [⟨"§ 3 a", "A20260020629", "27", 4⟩, ⟨"§ 3 a", "A20260020629", "32", 2⟩, ⟨"§ 3 a", "A20260020629", "33", 2⟩, ⟨"§ 3 a", "A20260020629", "34", 0⟩, ⟨"§ 3 a", "A20260020629", "36", 4⟩, ⟨"§ 3 a", "A20260020629", "48 a", 2⟩, ⟨"§ 4 a, stk. 1", "A20260020629", "35", 1⟩, ⟨"§ 4 a, stk. 1", "A20260020629", "37", 0⟩, ⟨"§ 4 a, stk. 1", "A20260020629", "38", 0⟩]
def expectedExtFaults_A20260020629_0 : List ParaFault := []
theorem ext_verified_A20260020629_0 : checkExtParaRefsTo DkLaw.D.A20260020629.law extRefs_A20260020629_0 = expectedExtFaults_A20260020629_0 := by decide +kernel

def extRefs_A20260097629_0 : List ExtParaRef := [⟨"§ 6, stk. 4", "A20260097629", "28", 0⟩]
def expectedExtFaults_A20260097629_0 : List ParaFault := []
theorem ext_verified_A20260097629_0 : checkExtParaRefsTo DkLaw.D.A20260097629.law extRefs_A20260097629_0 = expectedExtFaults_A20260097629_0 := by decide +kernel

end DkLaw.C.A20240100229
