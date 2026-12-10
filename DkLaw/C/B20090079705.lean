import DkLaw.Basic
import DkLaw.D.A20230033929
import DkLaw.D.A20230070329
import DkLaw.D.B20260040505

namespace DkLaw.C.B20090079705
open DkLaw

def extRefs_A20230033929_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20230033929", "39", 1⟩, ⟨"§ 1, stk. 2", "A20230033929", "39", 1⟩]
def expectedExtFaults_A20230033929_0 : List ParaFault := []
theorem ext_verified_A20230033929_0 : checkExtParaRefsTo DkLaw.D.A20230033929.law extRefs_A20230033929_0 = expectedExtFaults_A20230033929_0 := by decide +kernel

def extRefs_A20230070329_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20230070329", "12 a", 1⟩, ⟨"Indledning (hjemmel)", "A20230070329", "11", 1⟩, ⟨"Indledning (hjemmel)", "A20230070329", "58", 4⟩, ⟨"Indledning (hjemmel)", "A20230070329", "61 d", 2⟩, ⟨"Indledning (hjemmel)", "A20230070329", "72", 2⟩]
def expectedExtFaults_A20230070329_0 : List ParaFault := []
theorem ext_verified_A20230070329_0 : checkExtParaRefsTo DkLaw.D.A20230070329.law extRefs_A20230070329_0 = expectedExtFaults_A20230070329_0 := by decide +kernel

def extRefs_B20260040505_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "B20260040505", "7", 1⟩]
def expectedExtFaults_B20260040505_0 : List ParaFault := []
theorem ext_verified_B20260040505_0 : checkExtParaRefsTo DkLaw.D.B20260040505.law extRefs_B20260040505_0 = expectedExtFaults_B20260040505_0 := by decide +kernel

end DkLaw.C.B20090079705
