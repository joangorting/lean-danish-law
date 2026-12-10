import DkLaw.Basic
import DkLaw.D.A20230033929
import DkLaw.D.A20230070329

namespace DkLaw.C.B20120135805
open DkLaw

def extRefs_A20230033929_0 : List ExtParaRef := [⟨"§ 2", "A20230033929", "39", 1⟩, ⟨"§ 2", "A20230033929", "39", 2⟩, ⟨"§ 3", "A20230033929", "39", 1⟩, ⟨"§ 3", "A20230033929", "39", 2⟩, ⟨"§ 4, stk. 1", "A20230033929", "39", 1⟩, ⟨"§ 4, stk. 1", "A20230033929", "39", 2⟩, ⟨"§ 9", "A20230033929", "39", 1⟩, ⟨"§ 10, stk. 2", "A20230033929", "29", 1⟩, ⟨"§ 10, stk. 2", "A20230033929", "30", 0⟩, ⟨"§ 28, stk. 1", "A20230033929", "39", 1⟩, ⟨"§ 28, stk. 1", "A20230033929", "39", 2⟩, ⟨"§ 29, stk. 1", "A20230033929", "88", 1⟩, ⟨"§ 35, stk. 6", "A20230033929", "29", 1⟩, ⟨"§ 35, stk. 6", "A20230033929", "30", 0⟩, ⟨"§ 38, stk. 1", "A20230033929", "44", 1⟩, ⟨"§ 42", "A20230033929", "39", 1⟩, ⟨"§ 42", "A20230033929", "39", 2⟩]
def expectedExtFaults_A20230033929_0 : List ParaFault := []
theorem ext_verified_A20230033929_0 : checkExtParaRefsTo DkLaw.D.A20230033929.law extRefs_A20230033929_0 = expectedExtFaults_A20230033929_0 := by decide +kernel

def extRefs_A20230070329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230070329", "38", 2⟩, ⟨"Indledning (hjemmel)", "A20230070329", "43", 0⟩, ⟨"Indledning (hjemmel)", "A20230070329", "72", 2⟩]
def expectedExtFaults_A20230070329_0 : List ParaFault := []
theorem ext_verified_A20230070329_0 : checkExtParaRefsTo DkLaw.D.A20230070329.law extRefs_A20230070329_0 = expectedExtFaults_A20230070329_0 := by decide +kernel

end DkLaw.C.B20120135805
