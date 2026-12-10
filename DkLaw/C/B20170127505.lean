import DkLaw.Basic
import DkLaw.D.A20230033929
import DkLaw.D.A20230070329

namespace DkLaw.C.B20170127505
open DkLaw

def extRefs_A20230033929_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20230033929", "60", 2⟩, ⟨"§ 1, stk. 2", "A20230033929", "39", 1⟩]
def expectedExtFaults_A20230033929_0 : List ParaFault := []
theorem ext_verified_A20230033929_0 : checkExtParaRefsTo DkLaw.D.A20230033929.law extRefs_A20230033929_0 = expectedExtFaults_A20230033929_0 := by decide +kernel

def extRefs_A20230070329_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20230070329", "6", 0⟩, ⟨"§ 14, stk. 1", "A20230070329", "65", 2⟩, ⟨"Indledning (hjemmel)", "A20230070329", "38", 1⟩, ⟨"Indledning (hjemmel)", "A20230070329", "38", 2⟩, ⟨"Indledning (hjemmel)", "A20230070329", "43", 0⟩, ⟨"Indledning (hjemmel)", "A20230070329", "72", 2⟩, ⟨"Indledning (hjemmel)", "A20230070329", "60", 2⟩]
def expectedExtFaults_A20230070329_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20230070329 § 60, stk. 2", "stk_out_of_range"⟩]
theorem ext_verified_A20230070329_0 : checkExtParaRefsTo DkLaw.D.A20230070329.law extRefs_A20230070329_0 = expectedExtFaults_A20230070329_0 := by decide +kernel

end DkLaw.C.B20170127505
