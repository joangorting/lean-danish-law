import DkLaw.Basic
import DkLaw.D.A20150123729
import DkLaw.D.A20210128429

namespace DkLaw.C.A20250154029
open DkLaw

def extRefs_A20150123729_0 : List ExtParaRef := [⟨"§ 8, stk. 2", "A20150123729", "39", 0⟩, ⟨"§ 8, stk. 2", "A20150123729", "57", 0⟩, ⟨"§ 8, stk. 2", "A20150123729", "58", 0⟩]
def expectedExtFaults_A20150123729_0 : List ParaFault := []
theorem ext_verified_A20150123729_0 : checkExtParaRefsTo DkLaw.D.A20150123729.law extRefs_A20150123729_0 = expectedExtFaults_A20150123729_0 := by decide +kernel

def extRefs_A20210128429_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20210128429", "20", 0⟩]
def expectedExtFaults_A20210128429_0 : List ParaFault := []
theorem ext_verified_A20210128429_0 : checkExtParaRefsTo DkLaw.D.A20210128429.law extRefs_A20210128429_0 = expectedExtFaults_A20210128429_0 := by decide +kernel

end DkLaw.C.A20250154029
