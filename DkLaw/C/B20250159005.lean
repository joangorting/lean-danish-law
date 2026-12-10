import DkLaw.Basic
import DkLaw.D.A20230070329

namespace DkLaw.C.B20250159005
open DkLaw

def extRefs_A20230070329_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20230070329", "7", 0⟩, ⟨"§ 2, stk. 1", "A20230070329", "23", 1⟩, ⟨"§ 2, stk. 1", "A20230070329", "23", 2⟩, ⟨"§ 2, stk. 1", "A20230070329", "15", 5⟩, ⟨"§ 2, stk. 1", "A20230070329", "22", 1⟩, ⟨"§ 2, stk. 1", "A20230070329", "25", 0⟩, ⟨"§ 3, stk. 1", "A20230070329", "30", 0⟩, ⟨"§ 3, stk. 5", "A20230070329", "12 a", 5⟩, ⟨"§ 7, stk. 2", "A20230070329", "15", 5⟩, ⟨"§ 9, stk. 2", "A20230070329", "20 a", 0⟩, ⟨"§ 9, stk. 4", "A20230070329", "5", 1⟩, ⟨"§ 9, stk. 4", "A20230070329", "5", 2⟩, ⟨"§ 10, stk. 4", "A20230070329", "70", 0⟩, ⟨"Indledning (hjemmel)", "A20230070329", "19", 2⟩, ⟨"Indledning (hjemmel)", "A20230070329", "20 a", 2⟩, ⟨"Indledning (hjemmel)", "A20230070329", "70", 8⟩]
def expectedExtFaults_A20230070329_0 : List ParaFault := []
theorem ext_verified_A20230070329_0 : checkExtParaRefsTo DkLaw.D.A20230070329.law extRefs_A20230070329_0 = expectedExtFaults_A20230070329_0 := by decide +kernel

end DkLaw.C.B20250159005
