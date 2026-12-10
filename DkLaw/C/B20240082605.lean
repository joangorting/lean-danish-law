import DkLaw.Basic
import DkLaw.D.A20230070329
import DkLaw.D.B20240081605
import DkLaw.D.B20260078305

namespace DkLaw.C.B20240082605
open DkLaw

def extRefs_A20230070329_0 : List ExtParaRef := [⟨"§ 1", "A20230070329", "55", 5⟩, ⟨"Indledning (hjemmel)", "A20230070329", "55", 7⟩, ⟨"Indledning (hjemmel)", "A20230070329", "72", 2⟩]
def expectedExtFaults_A20230070329_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20230070329 § 55, stk. 7", "stk_out_of_range"⟩]
theorem ext_verified_A20230070329_0 : checkExtParaRefsTo DkLaw.D.A20230070329.law extRefs_A20230070329_0 = expectedExtFaults_A20230070329_0 := by decide +kernel

def extRefs_B20240081605_0 : List ExtParaRef := [⟨"§ 2, stk. 3", "B20240081605", "8", 0⟩, ⟨"§ 2, stk. 3", "B20240081605", "9", 0⟩]
def expectedExtFaults_B20240081605_0 : List ParaFault := []
theorem ext_verified_B20240081605_0 : checkExtParaRefsTo DkLaw.D.B20240081605.law extRefs_B20240081605_0 = expectedExtFaults_B20240081605_0 := by decide +kernel

def extRefs_B20260078305_0 : List ExtParaRef := [⟨"§ 13", "B20260078305", "68", 1⟩]
def expectedExtFaults_B20260078305_0 : List ParaFault := []
theorem ext_verified_B20260078305_0 : checkExtParaRefsTo DkLaw.D.B20260078305.law extRefs_B20260078305_0 = expectedExtFaults_B20260078305_0 := by decide +kernel

end DkLaw.C.B20240082605
