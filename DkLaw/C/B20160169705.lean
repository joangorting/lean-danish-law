import DkLaw.Basic
import DkLaw.D.A20240057229
import DkLaw.D.A20240114929

namespace DkLaw.C.B20160169705
open DkLaw

def extRefs_A20240057229_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20240057229", "11 e", 1⟩]
def expectedExtFaults_A20240057229_0 : List ParaFault := []
theorem ext_verified_A20240057229_0 : checkExtParaRefsTo DkLaw.D.A20240057229.law extRefs_A20240057229_0 = expectedExtFaults_A20240057229_0 := by decide +kernel

def extRefs_A20240114929_0 : List ExtParaRef := [⟨"§ 1", "A20240114929", "11 a", 1⟩, ⟨"Indledning (hjemmel)", "A20240114929", "11 a", 2⟩]
def expectedExtFaults_A20240114929_0 : List ParaFault := []
theorem ext_verified_A20240114929_0 : checkExtParaRefsTo DkLaw.D.A20240114929.law extRefs_A20240114929_0 = expectedExtFaults_A20240114929_0 := by decide +kernel

end DkLaw.C.B20160169705
