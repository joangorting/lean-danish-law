import DkLaw.Basic
import DkLaw.D.A20160171530
import DkLaw.D.A20240092729

namespace DkLaw.C.B20250078605
open DkLaw

def extRefs_A20160171530_0 : List ExtParaRef := [⟨"§ 8, stk. 2", "A20160171530", "21", 2⟩, ⟨"§ 8, stk. 2", "A20160171530", "21", 3⟩, ⟨"§ 8, stk. 2", "A20160171530", "21", 4⟩]
def expectedExtFaults_A20160171530_0 : List ParaFault := []
theorem ext_verified_A20160171530_0 : checkExtParaRefsTo DkLaw.D.A20160171530.law extRefs_A20160171530_0 = expectedExtFaults_A20160171530_0 := by decide +kernel

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240092729", "71", 3⟩, ⟨"Indledning (hjemmel)", "A20240092729", "78", 6⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

end DkLaw.C.B20250078605
