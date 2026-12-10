import DkLaw.Basic
import DkLaw.D.A20260036629
import DkLaw.D.A20260038129

namespace DkLaw.C.B20250029005
open DkLaw

def extRefs_A20260036629_0 : List ExtParaRef := [⟨"§ 1", "A20260036629", "46", 4⟩, ⟨"§ 1", "A20260036629", "46", 5⟩, ⟨"Indledning (hjemmel)", "A20260036629", "46", 6⟩]
def expectedExtFaults_A20260036629_0 : List ParaFault := []
theorem ext_verified_A20260036629_0 : checkExtParaRefsTo DkLaw.D.A20260036629.law extRefs_A20260036629_0 = expectedExtFaults_A20260036629_0 := by decide +kernel

def extRefs_A20260038129_0 : List ExtParaRef := [⟨"§ 1", "A20260038129", "19 a", 3⟩, ⟨"§ 1", "A20260038129", "19 a", 4⟩, ⟨"Indledning (hjemmel)", "A20260038129", "19 a", 5⟩]
def expectedExtFaults_A20260038129_0 : List ParaFault := []
theorem ext_verified_A20260038129_0 : checkExtParaRefsTo DkLaw.D.A20260038129.law extRefs_A20260038129_0 = expectedExtFaults_A20260038129_0 := by decide +kernel

end DkLaw.C.B20250029005
