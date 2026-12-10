import DkLaw.Basic
import DkLaw.D.A20230109129

namespace DkLaw.C.B20150085405
open DkLaw

def extRefs_A20230109129_0 : List ExtParaRef := [⟨"§ 3", "A20230109129", "53", 0⟩, ⟨"Indledning (hjemmel)", "A20230109129", "9", 4⟩, ⟨"Indledning (hjemmel)", "A20230109129", "9", 5⟩, ⟨"Indledning (hjemmel)", "A20230109129", "102", 1⟩, ⟨"Indledning (hjemmel)", "A20230109129", "113", 1⟩]
def expectedExtFaults_A20230109129_0 : List ParaFault := []
theorem ext_verified_A20230109129_0 : checkExtParaRefsTo DkLaw.D.A20230109129.law extRefs_A20230109129_0 = expectedExtFaults_A20230109129_0 := by decide +kernel

end DkLaw.C.B20150085405
