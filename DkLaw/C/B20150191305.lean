import DkLaw.Basic
import DkLaw.D.A20250174129

namespace DkLaw.C.B20150191305
open DkLaw

def extRefs_A20250174129_0 : List ExtParaRef := [⟨"§ 1", "A20250174129", "33", 1⟩, ⟨"§ 1", "A20250174129", "33", 2⟩, ⟨"§ 1", "A20250174129", "33", 3⟩, ⟨"§ 1", "A20250174129", "33", 4⟩, ⟨"§ 1", "A20250174129", "33", 5⟩, ⟨"§ 1", "A20250174129", "33", 6⟩, ⟨"§ 1", "A20250174129", "70", 4⟩, ⟨"§ 1", "A20250174129", "70", 5⟩, ⟨"§ 2", "A20250174129", "33", 1⟩, ⟨"§ 2", "A20250174129", "33", 4⟩, ⟨"§ 2", "A20250174129", "33", 6⟩, ⟨"§ 2", "A20250174129", "70", 4⟩, ⟨"§ 2", "A20250174129", "70", 5⟩, ⟨"§ 2", "A20250174129", "79", 5⟩, ⟨"Indledning (hjemmel)", "A20250174129", "33 a", 1⟩, ⟨"Indledning (hjemmel)", "A20250174129", "33 a", 2⟩]
def expectedExtFaults_A20250174129_0 : List ParaFault := []
theorem ext_verified_A20250174129_0 : checkExtParaRefsTo DkLaw.D.A20250174129.law extRefs_A20250174129_0 = expectedExtFaults_A20250174129_0 := by decide +kernel

end DkLaw.C.B20150191305
