import DkLaw.Basic
import DkLaw.D.A20230109129

namespace DkLaw.C.B20090007305
open DkLaw

def extRefs_A20230109129_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20230109129", "2", 2⟩, ⟨"§ 1, stk. 3", "A20230109129", "19", 2⟩, ⟨"§ 7", "A20230109129", "21 c", 0⟩, ⟨"§ 11", "A20230109129", "21 l", 6⟩]
def expectedExtFaults_A20230109129_0 : List ParaFault := [⟨"§ 7", "A20230109129 § 21 c", "missing_para"⟩, ⟨"§ 11", "A20230109129 § 21 l", "missing_para"⟩]
theorem ext_verified_A20230109129_0 : checkExtParaRefsTo DkLaw.D.A20230109129.law extRefs_A20230109129_0 = expectedExtFaults_A20230109129_0 := by decide +kernel

end DkLaw.C.B20090007305
