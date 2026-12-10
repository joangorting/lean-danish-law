import DkLaw.Basic
import DkLaw.D.A20240011629
import DkLaw.D.A20240092329

namespace DkLaw.C.B20240076905
open DkLaw

def extRefs_A20240011629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240011629", "1 a", 0⟩, ⟨"Indledning (hjemmel)", "A20240011629", "18", 2⟩, ⟨"Indledning (hjemmel)", "A20240011629", "18", 3⟩]
def expectedExtFaults_A20240011629_0 : List ParaFault := []
theorem ext_verified_A20240011629_0 : checkExtParaRefsTo DkLaw.D.A20240011629.law extRefs_A20240011629_0 = expectedExtFaults_A20240011629_0 := by decide +kernel

def extRefs_A20240092329_0 : List ExtParaRef := [⟨"§ 2", "A20240092329", "7", 0⟩, ⟨"§ 2", "A20240092329", "10", 0⟩, ⟨"§ 2", "A20240092329", "11", 0⟩]
def expectedExtFaults_A20240092329_0 : List ParaFault := []
theorem ext_verified_A20240092329_0 : checkExtParaRefsTo DkLaw.D.A20240092329.law extRefs_A20240092329_0 = expectedExtFaults_A20240092329_0 := by decide +kernel

end DkLaw.C.B20240076905
