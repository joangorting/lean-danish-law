import DkLaw.Basic
import DkLaw.D.A20240103129
import DkLaw.D.A20260046529
import DkLaw.D.A20260054429

namespace DkLaw.C.A20180069030
open DkLaw

def extRefs_A20240103129_0 : List ExtParaRef := [⟨"§ 11, stk. 1", "A20240103129", "65", 1⟩]
def expectedExtFaults_A20240103129_0 : List ParaFault := []
theorem ext_verified_A20240103129_0 : checkExtParaRefsTo DkLaw.D.A20240103129.law extRefs_A20240103129_0 = expectedExtFaults_A20240103129_0 := by decide +kernel

def extRefs_A20260046529_0 : List ExtParaRef := [⟨"§ 11, stk. 1", "A20260046529", "23 c", 1⟩]
def expectedExtFaults_A20260046529_0 : List ParaFault := []
theorem ext_verified_A20260046529_0 : checkExtParaRefsTo DkLaw.D.A20260046529.law extRefs_A20260046529_0 = expectedExtFaults_A20260046529_0 := by decide +kernel

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 11, stk. 1", "A20260054429", "78", 1⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := []
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

end DkLaw.C.A20180069030
