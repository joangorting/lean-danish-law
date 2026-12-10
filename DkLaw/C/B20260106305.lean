import DkLaw.Basic
import DkLaw.D.A20140045929
import DkLaw.D.A20260043429
import DkLaw.D.A20260046529

namespace DkLaw.C.B20260106305
open DkLaw

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "A20140045929", "3", 0⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20260043429_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260043429", "22", 2⟩]
def expectedExtFaults_A20260043429_0 : List ParaFault := []
theorem ext_verified_A20260043429_0 : checkExtParaRefsTo DkLaw.D.A20260043429.law extRefs_A20260043429_0 = expectedExtFaults_A20260043429_0 := by decide +kernel

def extRefs_A20260046529_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260046529", "23 c", 0⟩]
def expectedExtFaults_A20260046529_0 : List ParaFault := []
theorem ext_verified_A20260046529_0 : checkExtParaRefsTo DkLaw.D.A20260046529.law extRefs_A20260046529_0 = expectedExtFaults_A20260046529_0 := by decide +kernel

end DkLaw.C.B20260106305
