import DkLaw.Basic
import DkLaw.D.A20130045830

namespace DkLaw.C.B20230133305
open DkLaw

def extRefs_A20130045830_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20130045830", "3", 1⟩, ⟨"§ 1, stk. 3", "A20130045830", "3", 1⟩, ⟨"Indledning (hjemmel)", "A20130045830", "10 a", 0⟩]
def expectedExtFaults_A20130045830_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20130045830 § 10 a", "missing_para"⟩]
theorem ext_verified_A20130045830_0 : checkExtParaRefsTo DkLaw.D.A20130045830.law extRefs_A20130045830_0 = expectedExtFaults_A20130045830_0 := by decide +kernel

end DkLaw.C.B20230133305
