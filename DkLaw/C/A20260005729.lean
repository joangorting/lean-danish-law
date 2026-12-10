import DkLaw.Basic
import DkLaw.D.A20230038629
import DkLaw.D.A20250129429
import DkLaw.D.A20260054429

namespace DkLaw.C.A20260005729
open DkLaw

def extRefs_A20230038629_0 : List ExtParaRef := [⟨"§ 28, stk. 2", "A20230038629", "19", 0⟩]
def expectedExtFaults_A20230038629_0 : List ParaFault := []
theorem ext_verified_A20230038629_0 : checkExtParaRefsTo DkLaw.D.A20230038629.law extRefs_A20230038629_0 = expectedExtFaults_A20230038629_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 24, stk. 4", "A20250129429", "152", 0⟩, ⟨"§ 24, stk. 4", "A20250129429", "152 f", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 27, stk. 2", "A20260054429", "5", 0⟩, ⟨"§ 28, stk. 3", "A20260054429", "5", 0⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := []
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

end DkLaw.C.A20260005729
