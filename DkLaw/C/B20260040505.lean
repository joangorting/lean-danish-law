import DkLaw.Basic
import DkLaw.D.A20190133429
import DkLaw.D.A20250129429
import DkLaw.D.A20260089629

namespace DkLaw.C.B20260040505
open DkLaw

def extRefs_A20190133429_0 : List ExtParaRef := [⟨"§ 30, stk. 1", "A20190133429", "3", 0⟩, ⟨"§ 30, stk. 1", "A20190133429", "3 a", 0⟩, ⟨"§ 30, stk. 1", "A20190133429", "3 d", 0⟩, ⟨"Indledning (hjemmel)", "A20190133429", "1", 1⟩, ⟨"Indledning (hjemmel)", "A20190133429", "1", 2⟩, ⟨"Indledning (hjemmel)", "A20190133429", "2", 1⟩, ⟨"Indledning (hjemmel)", "A20190133429", "2", 2⟩]
def expectedExtFaults_A20190133429_0 : List ParaFault := [⟨"§ 30, stk. 1", "A20190133429 § 3 d", "missing_para"⟩]
theorem ext_verified_A20190133429_0 : checkExtParaRefsTo DkLaw.D.A20190133429.law extRefs_A20190133429_0 = expectedExtFaults_A20190133429_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 30, stk. 2", "A20250129429", "191", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 6, stk. 2", "A20260089629", "142", 0⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20260040505
