import DkLaw.Basic
import DkLaw.D.A20230070329
import DkLaw.D.A20260089629
import DkLaw.D.B20250156405

namespace DkLaw.C.B20230037005
open DkLaw

def extRefs_A20230070329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230070329", "38", 1⟩, ⟨"Indledning (hjemmel)", "A20230070329", "72", 2⟩]
def expectedExtFaults_A20230070329_0 : List ParaFault := []
theorem ext_verified_A20230070329_0 : checkExtParaRefsTo DkLaw.D.A20230070329.law extRefs_A20230070329_0 = expectedExtFaults_A20230070329_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260089629", "146", 1⟩, ⟨"§ 2, stk. 1", "A20260089629", "146", 2⟩, ⟨"§ 2, stk. 1", "A20260089629", "146", 3⟩, ⟨"§ 2, stk. 1", "A20260089629", "146", 4⟩, ⟨"§ 2, stk. 1", "A20260089629", "156", 0⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

def extRefs_B20250156405_0 : List ExtParaRef := [⟨"§ 6", "B20250156405", "7", 1⟩]
def expectedExtFaults_B20250156405_0 : List ParaFault := []
theorem ext_verified_B20250156405_0 : checkExtParaRefsTo DkLaw.D.B20250156405.law extRefs_B20250156405_0 = expectedExtFaults_B20250156405_0 := by decide +kernel

end DkLaw.C.B20230037005
