import DkLaw.Basic
import DkLaw.D.A20230109129

namespace DkLaw.C.B20260004105
open DkLaw

def extRefs_A20230109129_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20230109129", "39 d", 3⟩, ⟨"§ 3, stk. 2", "A20230109129", "39 d", 3⟩, ⟨"§ 15", "A20230109129", "70", 0⟩, ⟨"Indledning (hjemmel)", "A20230109129", "39 d", 4⟩]
def expectedExtFaults_A20230109129_0 : List ParaFault := [⟨"§ 3, stk. 1", "A20230109129 § 39 d", "missing_para"⟩, ⟨"§ 3, stk. 2", "A20230109129 § 39 d", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20230109129 § 39 d", "missing_para"⟩]
theorem ext_verified_A20230109129_0 : checkExtParaRefsTo DkLaw.D.A20230109129.law extRefs_A20230109129_0 = expectedExtFaults_A20230109129_0 := by decide +kernel

end DkLaw.C.B20260004105
