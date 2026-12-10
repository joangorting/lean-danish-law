import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20250125029
import DkLaw.D.A20260089629

namespace DkLaw.C.A20190012629
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 10, stk. 2", "A20140043329", "3", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20250125029_0 : List ExtParaRef := [⟨"§ 17, stk. 1", "A20250125029", "4", 0⟩]
def expectedExtFaults_A20250125029_0 : List ParaFault := []
theorem ext_verified_A20250125029_0 : checkExtParaRefsTo DkLaw.D.A20250125029.law extRefs_A20250125029_0 = expectedExtFaults_A20250125029_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20260089629", "18", 0⟩, ⟨"§ 4, stk. 1", "A20260089629", "5", 0⟩, ⟨"§ 4, stk. 1", "A20260089629", "18", 1⟩, ⟨"§ 4, stk. 1", "A20260089629", "18", 2⟩, ⟨"§ 4, stk. 1", "A20260089629", "18", 4⟩, ⟨"§ 5, stk. 4", "A20260089629", "26", 0⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.A20190012629
