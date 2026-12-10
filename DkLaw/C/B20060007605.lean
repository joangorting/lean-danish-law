import DkLaw.Basic
import DkLaw.D.A20170051029
import DkLaw.D.A20210128429
import DkLaw.D.A20240124329
import DkLaw.D.A20260097029

namespace DkLaw.C.B20060007605
open DkLaw

def extRefs_A20170051029_0 : List ExtParaRef := [⟨"§ 6, stk. 1", "A20170051029", "4", 0⟩]
def expectedExtFaults_A20170051029_0 : List ParaFault := []
theorem ext_verified_A20170051029_0 : checkExtParaRefsTo DkLaw.D.A20170051029.law extRefs_A20170051029_0 = expectedExtFaults_A20170051029_0 := by decide +kernel

def extRefs_A20210128429_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "A20210128429", "20", 0⟩, ⟨"§ 4, stk. 3", "A20210128429", "20", 0⟩]
def expectedExtFaults_A20210128429_0 : List ParaFault := []
theorem ext_verified_A20210128429_0 : checkExtParaRefsTo DkLaw.D.A20210128429.law extRefs_A20210128429_0 = expectedExtFaults_A20210128429_0 := by decide +kernel

def extRefs_A20240124329_0 : List ExtParaRef := [⟨"§ 2, stk. 3", "A20240124329", "2", 0⟩]
def expectedExtFaults_A20240124329_0 : List ParaFault := []
theorem ext_verified_A20240124329_0 : checkExtParaRefsTo DkLaw.D.A20240124329.law extRefs_A20240124329_0 = expectedExtFaults_A20240124329_0 := by decide +kernel

def extRefs_A20260097029_0 : List ExtParaRef := [⟨"§ 11", "A20260097029", "50", 3⟩]
def expectedExtFaults_A20260097029_0 : List ParaFault := []
theorem ext_verified_A20260097029_0 : checkExtParaRefsTo DkLaw.D.A20260097029.law extRefs_A20260097029_0 = expectedExtFaults_A20260097029_0 := by decide +kernel

end DkLaw.C.B20060007605
