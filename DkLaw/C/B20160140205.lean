import DkLaw.Basic
import DkLaw.D.A20260011829
import DkLaw.D.A20260040229

namespace DkLaw.C.B20160140205
open DkLaw

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 28, stk. 1", "A20260011829", "9", 0⟩, ⟨"§ 28, stk. 1", "A20260011829", "11", 0⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

def extRefs_A20260040229_0 : List ExtParaRef := [⟨"§ 27", "A20260040229", "135", 6⟩]
def expectedExtFaults_A20260040229_0 : List ParaFault := []
theorem ext_verified_A20260040229_0 : checkExtParaRefsTo DkLaw.D.A20260040229.law extRefs_A20260040229_0 = expectedExtFaults_A20260040229_0 := by decide +kernel

end DkLaw.C.B20160140205
