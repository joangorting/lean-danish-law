import DkLaw.Basic
import DkLaw.D.A20200012129

namespace DkLaw.C.B19890010405
open DkLaw

def extRefs_A20200012129_0 : List ExtParaRef := [⟨"§ 6, stk. 1", "A20200012129", "10", 0⟩, ⟨"§ 6, stk. 1", "A20200012129", "11 b", 0⟩, ⟨"§ 6, stk. 5", "A20200012129", "10", 0⟩, ⟨"§ 7, stk. 2", "A20200012129", "11 a", 0⟩, ⟨"§ 7, stk. 2", "A20200012129", "17", 2⟩, ⟨"§ 9, stk. 3", "A20200012129", "11 a", 0⟩]
def expectedExtFaults_A20200012129_0 : List ParaFault := [⟨"§ 6, stk. 1", "A20200012129 § 10", "missing_para"⟩, ⟨"§ 6, stk. 1", "A20200012129 § 11 b", "missing_para"⟩, ⟨"§ 6, stk. 5", "A20200012129 § 10", "missing_para"⟩, ⟨"§ 7, stk. 2", "A20200012129 § 11 a", "missing_para"⟩, ⟨"§ 7, stk. 2", "A20200012129 § 17", "missing_para"⟩, ⟨"§ 9, stk. 3", "A20200012129 § 11 a", "missing_para"⟩]
theorem ext_verified_A20200012129_0 : checkExtParaRefsTo DkLaw.D.A20200012129.law extRefs_A20200012129_0 = expectedExtFaults_A20200012129_0 := by decide +kernel

end DkLaw.C.B19890010405
