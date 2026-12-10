import DkLaw.Basic
import DkLaw.D.A20230033929
import DkLaw.D.A20230070329
import DkLaw.D.B20260078305

namespace DkLaw.C.B20180165505
open DkLaw

def extRefs_A20230033929_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20230033929", "11", 0⟩, ⟨"§ 1, stk. 3", "A20230033929", "29", 0⟩, ⟨"§ 21, stk. 1", "A20230033929", "40 d", 0⟩, ⟨"Indledning (hjemmel)", "A20230033929", "39", 4⟩, ⟨"Indledning (hjemmel)", "A20230033929", "40 d", 2⟩, ⟨"Indledning (hjemmel)", "A20230033929", "104", 3⟩]
def expectedExtFaults_A20230033929_0 : List ParaFault := []
theorem ext_verified_A20230033929_0 : checkExtParaRefsTo DkLaw.D.A20230033929.law extRefs_A20230033929_0 = expectedExtFaults_A20230033929_0 := by decide +kernel

def extRefs_A20230070329_0 : List ExtParaRef := [⟨"§ 21, stk. 1", "A20230070329", "12 c", 2⟩, ⟨"Indledning (hjemmel)", "A20230070329", "12", 6⟩, ⟨"Indledning (hjemmel)", "A20230070329", "12 c", 3⟩, ⟨"Indledning (hjemmel)", "A20230070329", "38", 0⟩, ⟨"Indledning (hjemmel)", "A20230070329", "72", 2⟩]
def expectedExtFaults_A20230070329_0 : List ParaFault := []
theorem ext_verified_A20230070329_0 : checkExtParaRefsTo DkLaw.D.A20230070329.law extRefs_A20230070329_0 = expectedExtFaults_A20230070329_0 := by decide +kernel

def extRefs_B20260078305_0 : List ExtParaRef := [⟨"§ 19, stk. 1", "B20260078305", "68", 0⟩]
def expectedExtFaults_B20260078305_0 : List ParaFault := []
theorem ext_verified_B20260078305_0 : checkExtParaRefsTo DkLaw.D.B20260078305.law extRefs_B20260078305_0 = expectedExtFaults_B20260078305_0 := by decide +kernel

end DkLaw.C.B20180165505
