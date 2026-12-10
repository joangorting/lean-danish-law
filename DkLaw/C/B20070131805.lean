import DkLaw.Basic
import DkLaw.D.A20230033929
import DkLaw.D.A20230070329

namespace DkLaw.C.B20070131805
open DkLaw

def extRefs_A20230033929_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20230033929", "2", 0⟩, ⟨"§ 1, stk. 2", "A20230033929", "60", 1⟩, ⟨"§ 2, stk. 1", "A20230033929", "7", 0⟩, ⟨"§ 3", "A20230033929", "39", 1⟩, ⟨"§ 4", "A20230033929", "39", 1⟩, ⟨"§ 25", "A20230033929", "44", 1⟩, ⟨"§ 31, stk. 2", "A20230033929", "39", 1⟩, ⟨"§ 31, stk. 3", "A20230033929", "39", 1⟩]
def expectedExtFaults_A20230033929_0 : List ParaFault := []
theorem ext_verified_A20230033929_0 : checkExtParaRefsTo DkLaw.D.A20230033929.law extRefs_A20230033929_0 = expectedExtFaults_A20230033929_0 := by decide +kernel

def extRefs_A20230070329_0 : List ExtParaRef := [⟨"§ 25", "A20230070329", "65", 1⟩, ⟨"§ 25", "A20230070329", "65", 2⟩, ⟨"Indledning (hjemmel)", "A20230070329", "38", 1⟩, ⟨"Indledning (hjemmel)", "A20230070329", "42", 1⟩, ⟨"Indledning (hjemmel)", "A20230070329", "42", 2⟩, ⟨"Indledning (hjemmel)", "A20230070329", "42", 3⟩]
def expectedExtFaults_A20230070329_0 : List ParaFault := []
theorem ext_verified_A20230070329_0 : checkExtParaRefsTo DkLaw.D.A20230070329.law extRefs_A20230070329_0 = expectedExtFaults_A20230070329_0 := by decide +kernel

end DkLaw.C.B20070131805
