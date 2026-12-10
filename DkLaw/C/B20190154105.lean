import DkLaw.Basic
import DkLaw.D.A20230033929
import DkLaw.D.A20230070329
import DkLaw.D.B20120135805

namespace DkLaw.C.B20190154105
open DkLaw

def extRefs_A20230033929_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20230033929", "39", 1⟩, ⟨"§ 2, stk. 1", "A20230033929", "39", 1⟩, ⟨"§ 2, stk. 2", "A20230033929", "41 b", 1⟩, ⟨"§ 3", "A20230033929", "39", 1⟩, ⟨"§ 4, stk. 1", "A20230033929", "39", 1⟩, ⟨"§ 9, stk. 1", "A20230033929", "39", 1⟩, ⟨"§ 11, stk. 1", "A20230033929", "41 c", 1⟩, ⟨"§ 23, stk. 2", "A20230033929", "88", 1⟩, ⟨"§ 23, stk. 3", "A20230033929", "30", 0⟩, ⟨"§ 26, stk. 2", "A20230033929", "29", 1⟩, ⟨"§ 26, stk. 2", "A20230033929", "30", 0⟩, ⟨"§ 35, stk. 1", "A20230033929", "39", 1⟩, ⟨"§ 37, stk. 1", "A20230033929", "39", 1⟩, ⟨"§ 38, stk. 1", "A20230033929", "39", 1⟩, ⟨"§ 47", "A20230033929", "41 c", 3⟩, ⟨"§ 48, stk. 1", "A20230033929", "44", 1⟩, ⟨"§ 51", "A20230033929", "39", 1⟩, ⟨"§ 52", "A20230033929", "41", 0⟩, ⟨"Indledning (hjemmel)", "A20230033929", "29", 3⟩, ⟨"Indledning (hjemmel)", "A20230033929", "39 a", 1⟩, ⟨"Indledning (hjemmel)", "A20230033929", "39 b", 0⟩, ⟨"Indledning (hjemmel)", "A20230033929", "41 c", 0⟩, ⟨"Indledning (hjemmel)", "A20230033929", "41 d", 0⟩, ⟨"Indledning (hjemmel)", "A20230033929", "43 a", 0⟩, ⟨"Indledning (hjemmel)", "A20230033929", "59 a", 5⟩, ⟨"Indledning (hjemmel)", "A20230033929", "92", 3⟩, ⟨"Indledning (hjemmel)", "A20230033929", "104", 3⟩]
def expectedExtFaults_A20230033929_0 : List ParaFault := [⟨"§ 47", "A20230033929 § 41 c, stk. 3", "stk_out_of_range"⟩]
theorem ext_verified_A20230033929_0 : checkExtParaRefsTo DkLaw.D.A20230033929.law extRefs_A20230033929_0 = expectedExtFaults_A20230033929_0 := by decide +kernel

def extRefs_A20230070329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230070329", "38", 2⟩, ⟨"Indledning (hjemmel)", "A20230070329", "43", 0⟩, ⟨"Indledning (hjemmel)", "A20230070329", "72", 2⟩]
def expectedExtFaults_A20230070329_0 : List ParaFault := []
theorem ext_verified_A20230070329_0 : checkExtParaRefsTo DkLaw.D.A20230070329.law extRefs_A20230070329_0 = expectedExtFaults_A20230070329_0 := by decide +kernel

def extRefs_B20120135805_0 : List ExtParaRef := [⟨"§ 26, stk. 3", "B20120135805", "35", 0⟩]
def expectedExtFaults_B20120135805_0 : List ParaFault := []
theorem ext_verified_B20120135805_0 : checkExtParaRefsTo DkLaw.D.B20120135805.law extRefs_B20120135805_0 = expectedExtFaults_B20120135805_0 := by decide +kernel

end DkLaw.C.B20190154105
