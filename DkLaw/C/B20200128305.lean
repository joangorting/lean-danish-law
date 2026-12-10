import DkLaw.Basic
import DkLaw.D.A20240011629
import DkLaw.D.A20250129429
import DkLaw.D.B20200128205

namespace DkLaw.C.B20200128305
open DkLaw

def extRefs_A20240011629_0 : List ExtParaRef := [⟨"§ 31", "A20240011629", "14 a", 2⟩, ⟨"§ 33", "A20240011629", "14 a", 2⟩, ⟨"§ 33", "A20240011629", "14 a", 3⟩, ⟨"Indledning (hjemmel)", "A20240011629", "1 a", 0⟩, ⟨"Indledning (hjemmel)", "A20240011629", "14 a", 0⟩, ⟨"Indledning (hjemmel)", "A20240011629", "18", 2⟩, ⟨"Indledning (hjemmel)", "A20240011629", "18", 3⟩]
def expectedExtFaults_A20240011629_0 : List ParaFault := []
theorem ext_verified_A20240011629_0 : checkExtParaRefsTo DkLaw.D.A20240011629.law extRefs_A20240011629_0 = expectedExtFaults_A20240011629_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 31", "A20250129429", "152", 0⟩, ⟨"§ 31", "A20250129429", "152 e", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_B20200128205_0 : List ExtParaRef := [⟨"§ 12, stk. 4", "B20200128205", "1", 3⟩]
def expectedExtFaults_B20200128205_0 : List ParaFault := []
theorem ext_verified_B20200128205_0 : checkExtParaRefsTo DkLaw.D.B20200128205.law extRefs_B20200128205_0 = expectedExtFaults_B20200128205_0 := by decide +kernel

end DkLaw.C.B20200128305
