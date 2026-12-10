import DkLaw.Basic
import DkLaw.D.A20210173629

namespace DkLaw.C.B20090101005
open DkLaw

def extRefs_A20210173629_0 : List ExtParaRef := [⟨"§ 2", "A20210173629", "13", 2⟩]
def expectedExtFaults_A20210173629_0 : List ParaFault := [⟨"§ 2", "A20210173629 § 13", "missing_para"⟩]
theorem ext_verified_A20210173629_0 : checkExtParaRefsTo DkLaw.D.A20210173629.law extRefs_A20210173629_0 = expectedExtFaults_A20210173629_0 := by decide +kernel

end DkLaw.C.B20090101005
