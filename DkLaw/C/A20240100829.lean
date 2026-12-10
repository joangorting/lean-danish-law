import DkLaw.Basic
import DkLaw.D.A20020079029
import DkLaw.D.A20230033929
import DkLaw.D.A20250129429
import DkLaw.D.A20260089629

namespace DkLaw.C.A20240100829
open DkLaw

def extRefs_A20020079029_0 : List ExtParaRef := [⟨"§ 92, stk. 2", "A20020079029", "26", 0⟩]
def expectedExtFaults_A20020079029_0 : List ParaFault := []
theorem ext_verified_A20020079029_0 : checkExtParaRefsTo DkLaw.D.A20020079029.law extRefs_A20020079029_0 = expectedExtFaults_A20020079029_0 := by decide +kernel

def extRefs_A20230033929_0 : List ExtParaRef := [⟨"§ 74, stk. 3", "A20230033929", "39", 5⟩]
def expectedExtFaults_A20230033929_0 : List ParaFault := []
theorem ext_verified_A20230033929_0 : checkExtParaRefsTo DkLaw.D.A20230033929.law extRefs_A20230033929_0 = expectedExtFaults_A20230033929_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 12, stk. 5", "A20250129429", "79", 1⟩, ⟨"§ 12, stk. 5", "A20250129429", "79", 4⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 22, stk. 1", "A20260089629", "27 d", 0⟩, ⟨"§ 22, stk. 1", "A20260089629", "27 e", 0⟩, ⟨"§ 22, stk. 3", "A20260089629", "27 d", 0⟩, ⟨"§ 22, stk. 3", "A20260089629", "27 e", 0⟩, ⟨"§ 41, stk. 1", "A20260089629", "142", 4⟩, ⟨"§ 70 b, stk. 3", "A20260089629", "213 c", 1⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.A20240100829
