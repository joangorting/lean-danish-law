import DkLaw.Basic
import DkLaw.D.A20230033929
import DkLaw.D.A20230070329

namespace DkLaw.C.B20210145705
open DkLaw

def extRefs_A20230033929_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20230033929", "29", 0⟩, ⟨"§ 3, stk. 2", "A20230033929", "29", 0⟩]
def expectedExtFaults_A20230033929_0 : List ParaFault := []
theorem ext_verified_A20230033929_0 : checkExtParaRefsTo DkLaw.D.A20230033929.law extRefs_A20230033929_0 = expectedExtFaults_A20230033929_0 := by decide +kernel

def extRefs_A20230070329_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20230070329", "56", 1⟩, ⟨"§ 3, stk. 2", "A20230070329", "56", 1⟩, ⟨"§ 6, stk. 1", "A20230070329", "56", 1⟩, ⟨"§ 7, stk. 1", "A20230070329", "56", 1⟩, ⟨"§ 7, stk. 2", "A20230070329", "56", 1⟩, ⟨"Indledning (hjemmel)", "A20230070329", "38", 1⟩, ⟨"Indledning (hjemmel)", "A20230070329", "43", 0⟩, ⟨"Indledning (hjemmel)", "A20230070329", "72", 2⟩]
def expectedExtFaults_A20230070329_0 : List ParaFault := []
theorem ext_verified_A20230070329_0 : checkExtParaRefsTo DkLaw.D.A20230070329.law extRefs_A20230070329_0 = expectedExtFaults_A20230070329_0 := by decide +kernel

end DkLaw.C.B20210145705
