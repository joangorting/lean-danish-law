import DkLaw.Basic
import DkLaw.D.A20230070329
import DkLaw.D.B20250159105

namespace DkLaw.C.B20170122205
open DkLaw

def extRefs_A20230070329_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20230070329", "22", 0⟩, ⟨"§ 3, stk. 3", "A20230070329", "22", 0⟩, ⟨"§ 3, stk. 3", "A20230070329", "19", 0⟩, ⟨"§ 4", "A20230070329", "74", 0⟩, ⟨"Indledning (hjemmel)", "A20230070329", "47", 3⟩]
def expectedExtFaults_A20230070329_0 : List ParaFault := []
theorem ext_verified_A20230070329_0 : checkExtParaRefsTo DkLaw.D.A20230070329.law extRefs_A20230070329_0 = expectedExtFaults_A20230070329_0 := by decide +kernel

def extRefs_B20250159105_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "B20250159105", "1", 0⟩]
def expectedExtFaults_B20250159105_0 : List ParaFault := []
theorem ext_verified_B20250159105_0 : checkExtParaRefsTo DkLaw.D.B20250159105.law extRefs_B20250159105_0 = expectedExtFaults_B20250159105_0 := by decide +kernel

end DkLaw.C.B20170122205
