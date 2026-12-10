import DkLaw.Basic
import DkLaw.D.A20220034130
import DkLaw.D.A20230070329

namespace DkLaw.C.B20250159105
open DkLaw

def extRefs_A20220034130_0 : List ExtParaRef := [⟨"§ 13, stk. 3", "A20220034130", "63", 0⟩]
def expectedExtFaults_A20220034130_0 : List ParaFault := []
theorem ext_verified_A20220034130_0 : checkExtParaRefsTo DkLaw.D.A20220034130.law extRefs_A20220034130_0 = expectedExtFaults_A20220034130_0 := by decide +kernel

def extRefs_A20230070329_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20230070329", "12 a", 0⟩, ⟨"§ 1, stk. 3", "A20230070329", "12 a", 0⟩, ⟨"§ 2, stk. 1", "A20230070329", "12", 3⟩, ⟨"§ 7, stk. 1", "A20230070329", "49", 0⟩, ⟨"Indledning (hjemmel)", "A20230070329", "3 b", 1⟩, ⟨"Indledning (hjemmel)", "A20230070329", "47", 1⟩, ⟨"Indledning (hjemmel)", "A20230070329", "72", 2⟩]
def expectedExtFaults_A20230070329_0 : List ParaFault := []
theorem ext_verified_A20230070329_0 : checkExtParaRefsTo DkLaw.D.A20230070329.law extRefs_A20230070329_0 = expectedExtFaults_A20230070329_0 := by decide +kernel

end DkLaw.C.B20250159105
