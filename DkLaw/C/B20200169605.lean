import DkLaw.Basic
import DkLaw.D.A20260054429
import DkLaw.D.B20100132205

namespace DkLaw.C.B20200169605
open DkLaw

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260054429", "8", 0⟩, ⟨"Indledning (hjemmel)", "A20260054429", "82", 5⟩, ⟨"Indledning (hjemmel)", "A20260054429", "88", 1⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := [⟨"§ 2, stk. 1", "A20260054429 § 8", "repealed_para"⟩]
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

def extRefs_B20100132205_0 : List ExtParaRef := [⟨"§ 4, stk. 4", "B20100132205", "7", 0⟩, ⟨"§ 4, stk. 4", "B20100132205", "9", 0⟩, ⟨"§ 4, stk. 4", "B20100132205", "2", 0⟩, ⟨"§ 4, stk. 4", "B20100132205", "5", 0⟩]
def expectedExtFaults_B20100132205_0 : List ParaFault := []
theorem ext_verified_B20100132205_0 : checkExtParaRefsTo DkLaw.D.B20100132205.law extRefs_B20100132205_0 = expectedExtFaults_B20100132205_0 := by decide +kernel

end DkLaw.C.B20200169605
