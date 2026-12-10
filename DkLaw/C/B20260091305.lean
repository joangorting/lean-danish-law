import DkLaw.Basic
import DkLaw.D.A20230109129

namespace DkLaw.C.B20260091305
open DkLaw

def extRefs_A20230109129_0 : List ExtParaRef := [⟨"§ 2", "A20230109129", "57", 1⟩, ⟨"§ 3", "A20230109129", "24", 0⟩, ⟨"§ 3", "A20230109129", "25", 0⟩, ⟨"Indledning (hjemmel)", "A20230109129", "39 d", 3⟩, ⟨"Indledning (hjemmel)", "A20230109129", "112", 1⟩, ⟨"Indledning (hjemmel)", "A20230109129", "113", 1⟩, ⟨"Indledning (hjemmel)", "A20230109129", "113", 2⟩]
def expectedExtFaults_A20230109129_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20230109129 § 39 d", "missing_para"⟩]
theorem ext_verified_A20230109129_0 : checkExtParaRefsTo DkLaw.D.A20230109129.law extRefs_A20230109129_0 = expectedExtFaults_A20230109129_0 := by decide +kernel

end DkLaw.C.B20260091305
