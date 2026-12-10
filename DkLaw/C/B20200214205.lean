import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20260011829

namespace DkLaw.C.B20200214205
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20140043329", "19", 1⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 1", "A20260011829", "121", 1⟩, ⟨"Indledning (hjemmel)", "A20260011829", "123", 10⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

end DkLaw.C.B20200214205
