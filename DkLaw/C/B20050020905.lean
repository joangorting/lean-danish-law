import DkLaw.Basic
import DkLaw.D.A20260011829

namespace DkLaw.C.B20050020905
open DkLaw

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 4", "A20260011829", "76", 0⟩, ⟨"§ 4", "A20260011829", "8", 0⟩, ⟨"§ 5", "A20260011829", "72", 0⟩, ⟨"§ 5", "A20260011829", "75", 0⟩, ⟨"§ 5", "A20260011829", "88 a", 1⟩, ⟨"§ 5", "A20260011829", "124 h", 0⟩, ⟨"§ 5", "A20260011829", "124 p", 0⟩, ⟨"§ 5", "A20260011829", "124 q", 0⟩, ⟨"§ 5", "A20260011829", "5", 0⟩, ⟨"§ 5", "A20260011829", "7", 0⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := [⟨"§ 4", "A20260011829 § 76", "repealed_para"⟩, ⟨"§ 5", "A20260011829 § 72", "repealed_para"⟩, ⟨"§ 5", "A20260011829 § 75", "repealed_para"⟩, ⟨"§ 5", "A20260011829 § 124 h", "repealed_para"⟩, ⟨"§ 5", "A20260011829 § 124 p", "repealed_para"⟩]
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

end DkLaw.C.B20050020905
