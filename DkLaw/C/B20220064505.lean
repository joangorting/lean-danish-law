import DkLaw.Basic
import DkLaw.D.A20050029530
import DkLaw.D.A20140095529

namespace DkLaw.C.B20220064505
open DkLaw

def extRefs_A20050029530_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20050029530", "2 a", 0⟩]
def expectedExtFaults_A20050029530_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20050029530 § 2 a", "missing_para"⟩]
theorem ext_verified_A20050029530_0 : checkExtParaRefsTo DkLaw.D.A20050029530.law extRefs_A20050029530_0 = expectedExtFaults_A20050029530_0 := by decide +kernel

def extRefs_A20140095529_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20140095529", "2 a", 0⟩]
def expectedExtFaults_A20140095529_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20140095529 § 2 a", "missing_para"⟩]
theorem ext_verified_A20140095529_0 : checkExtParaRefsTo DkLaw.D.A20140095529.law extRefs_A20140095529_0 = expectedExtFaults_A20140095529_0 := by decide +kernel

end DkLaw.C.B20220064505
