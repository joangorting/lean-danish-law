import DkLaw.Basic
import DkLaw.D.A20240103129

namespace DkLaw.C.B20160170605
open DkLaw

def extRefs_A20240103129_0 : List ExtParaRef := [⟨"§ 1", "A20240103129", "47", 6⟩, ⟨"§ 2", "A20240103129", "41", 3⟩, ⟨"§ 2", "A20240103129", "43 a", 7⟩, ⟨"§ 2", "A20240103129", "44", 5⟩, ⟨"§ 2", "A20240103129", "47", 9⟩, ⟨"Indledning (hjemmel)", "A20240103129", "56 a", 0⟩]
def expectedExtFaults_A20240103129_0 : List ParaFault := [⟨"§ 2", "A20240103129 § 43 a", "repealed_para"⟩, ⟨"§ 2", "A20240103129 § 44", "repealed_para"⟩]
theorem ext_verified_A20240103129_0 : checkExtParaRefsTo DkLaw.D.A20240103129.law extRefs_A20240103129_0 = expectedExtFaults_A20240103129_0 := by decide +kernel

end DkLaw.C.B20160170605
