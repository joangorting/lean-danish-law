import DkLaw.Basic
import DkLaw.D.A20230033929
import DkLaw.D.A20230070329

namespace DkLaw.C.B20170134505
open DkLaw

def extRefs_A20230033929_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20230033929", "60", 2⟩, ⟨"§ 2", "A20230033929", "39", 1⟩, ⟨"§ 3", "A20230033929", "39", 1⟩, ⟨"§ 6, stk. 1", "A20230033929", "39", 1⟩, ⟨"§ 17, stk. 1", "A20230033929", "39", 1⟩, ⟨"§ 17, stk. 3", "A20230033929", "39", 1⟩, ⟨"Indledning (hjemmel)", "A20230033929", "39 a", 1⟩, ⟨"Indledning (hjemmel)", "A20230033929", "39 b", 0⟩, ⟨"Indledning (hjemmel)", "A20230033929", "60", 2⟩, ⟨"Indledning (hjemmel)", "A20230033929", "104", 3⟩]
def expectedExtFaults_A20230033929_0 : List ParaFault := []
theorem ext_verified_A20230033929_0 : checkExtParaRefsTo DkLaw.D.A20230033929.law extRefs_A20230033929_0 = expectedExtFaults_A20230033929_0 := by decide +kernel

def extRefs_A20230070329_0 : List ExtParaRef := [⟨"§ 8", "A20230070329", "9", 1⟩, ⟨"§ 8", "A20230070329", "9", 3⟩]
def expectedExtFaults_A20230070329_0 : List ParaFault := []
theorem ext_verified_A20230070329_0 : checkExtParaRefsTo DkLaw.D.A20230070329.law extRefs_A20230070329_0 = expectedExtFaults_A20230070329_0 := by decide +kernel

end DkLaw.C.B20170134505
