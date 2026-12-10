import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20160171530

namespace DkLaw.C.A20230105029
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 22, stk. 2", "A20140043329", "3", 0⟩, ⟨"§ 22, stk. 2", "A20140043329", "4", 1⟩, ⟨"§ 22, stk. 2", "A20140043329", "6", 0⟩, ⟨"§ 22, stk. 2", "A20140043329", "27", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20160171530_0 : List ExtParaRef := [⟨"§ 23, stk. 1", "A20160171530", "3", 1⟩, ⟨"§ 23, stk. 2", "A20160171530", "21", 0⟩]
def expectedExtFaults_A20160171530_0 : List ParaFault := []
theorem ext_verified_A20160171530_0 : checkExtParaRefsTo DkLaw.D.A20160171530.law extRefs_A20160171530_0 = expectedExtFaults_A20160171530_0 := by decide +kernel

end DkLaw.C.A20230105029
