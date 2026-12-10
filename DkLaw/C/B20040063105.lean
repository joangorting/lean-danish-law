import DkLaw.Basic
import DkLaw.D.A20200090830

namespace DkLaw.C.B20040063105
open DkLaw

def extRefs_A20200090830_0 : List ExtParaRef := [⟨"§ 1", "A20200090830", "10 a", 0⟩, ⟨"§ 2", "A20200090830", "10 a", 4⟩]
def expectedExtFaults_A20200090830_0 : List ParaFault := [⟨"§ 1", "A20200090830 § 10 a", "missing_para"⟩, ⟨"§ 2", "A20200090830 § 10 a", "missing_para"⟩]
theorem ext_verified_A20200090830_0 : checkExtParaRefsTo DkLaw.D.A20200090830.law extRefs_A20200090830_0 = expectedExtFaults_A20200090830_0 := by decide +kernel

end DkLaw.C.B20040063105
