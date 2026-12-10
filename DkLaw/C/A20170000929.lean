import DkLaw.Basic
import DkLaw.D.A20160171530
import DkLaw.D.A20240092329

namespace DkLaw.C.A20170000929
open DkLaw

def extRefs_A20160171530_0 : List ExtParaRef := [⟨"§ 32, stk. 1", "A20160171530", "21", 2⟩, ⟨"§ 32, stk. 1", "A20160171530", "21", 3⟩, ⟨"§ 32, stk. 1", "A20160171530", "21", 4⟩, ⟨"§ 34", "A20160171530", "3", 1⟩]
def expectedExtFaults_A20160171530_0 : List ParaFault := []
theorem ext_verified_A20160171530_0 : checkExtParaRefsTo DkLaw.D.A20160171530.law extRefs_A20160171530_0 = expectedExtFaults_A20160171530_0 := by decide +kernel

def extRefs_A20240092329_0 : List ExtParaRef := [⟨"§ 25 a", "A20240092329", "7", 0⟩, ⟨"§ 25 a", "A20240092329", "11", 0⟩, ⟨"§ 25 h", "A20240092329", "52", 0⟩]
def expectedExtFaults_A20240092329_0 : List ParaFault := []
theorem ext_verified_A20240092329_0 : checkExtParaRefsTo DkLaw.D.A20240092329.law extRefs_A20240092329_0 = expectedExtFaults_A20240092329_0 := by decide +kernel

end DkLaw.C.A20170000929
