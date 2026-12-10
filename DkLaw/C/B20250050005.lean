import DkLaw.Basic
import DkLaw.D.A20160171530
import DkLaw.D.A20240103129

namespace DkLaw.C.B20250050005
open DkLaw

def extRefs_A20160171530_0 : List ExtParaRef := [⟨"§ 8, stk. 4", "A20160171530", "21", 0⟩]
def expectedExtFaults_A20160171530_0 : List ParaFault := []
theorem ext_verified_A20160171530_0 : checkExtParaRefsTo DkLaw.D.A20160171530.law extRefs_A20160171530_0 = expectedExtFaults_A20160171530_0 := by decide +kernel

def extRefs_A20240103129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240103129", "3", 11⟩, ⟨"Indledning (hjemmel)", "A20240103129", "73", 1⟩]
def expectedExtFaults_A20240103129_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20240103129 § 3, stk. 11", "stk_out_of_range"⟩]
theorem ext_verified_A20240103129_0 : checkExtParaRefsTo DkLaw.D.A20240103129.law extRefs_A20240103129_0 = expectedExtFaults_A20240103129_0 := by decide +kernel

end DkLaw.C.B20250050005
