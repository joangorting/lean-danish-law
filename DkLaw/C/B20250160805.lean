import DkLaw.Basic
import DkLaw.D.A20230033929
import DkLaw.D.A20260089629
import DkLaw.D.B20250160705

namespace DkLaw.C.B20250160805
open DkLaw

def extRefs_A20230033929_0 : List ExtParaRef := [⟨"§ 3", "A20230033929", "39", 1⟩, ⟨"§ 42, stk. 2", "A20230033929", "39", 1⟩]
def expectedExtFaults_A20230033929_0 : List ParaFault := []
theorem ext_verified_A20230033929_0 : checkExtParaRefsTo DkLaw.D.A20230033929.law extRefs_A20230033929_0 = expectedExtFaults_A20230033929_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 43, stk. 1", "A20260089629", "78", 3⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

def extRefs_B20250160705_0 : List ExtParaRef := [⟨"§ 23, stk. 4", "B20250160705", "10", 0⟩, ⟨"§ 26, stk. 1", "B20250160705", "42", 0⟩, ⟨"§ 26, stk. 1", "B20250160705", "10", 0⟩]
def expectedExtFaults_B20250160705_0 : List ParaFault := []
theorem ext_verified_B20250160705_0 : checkExtParaRefsTo DkLaw.D.B20250160705.law extRefs_B20250160705_0 = expectedExtFaults_B20250160705_0 := by decide +kernel

end DkLaw.C.B20250160805
