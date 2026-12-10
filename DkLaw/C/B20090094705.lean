import DkLaw.Basic
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829
import DkLaw.D.A20260089629

namespace DkLaw.C.B20090094705
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250129429", "71", 3⟩, ⟨"§ 3, stk. 1", "A20250129429", "68", 0⟩, ⟨"§ 3, stk. 1", "A20250129429", "70", 0⟩, ⟨"§ 3, stk. 1", "A20250129429", "71", 1⟩, ⟨"§ 3, stk. 2", "A20250129429", "71", 2⟩, ⟨"§ 6", "A20250129429", "59", 2⟩, ⟨"§ 8, stk. 1", "A20250129429", "71", 1⟩, ⟨"§ 8, stk. 1", "A20250129429", "71", 2⟩, ⟨"§ 8, stk. 2", "A20250129429", "72", 0⟩, ⟨"§ 16, stk. 1", "A20250129429", "68", 0⟩, ⟨"§ 16, stk. 1", "A20250129429", "70", 0⟩, ⟨"§ 16, stk. 2", "A20250129429", "71", 2⟩, ⟨"Indledning (hjemmel)", "A20250129429", "71", 3⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 9, stk. 2", "A20250129829", "762", 1⟩, ⟨"§ 9, stk. 2", "A20250129829", "771", 0⟩, ⟨"§ 9, stk. 2", "A20250129829", "772", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 14, stk. 3", "A20260089629", "37", 0⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20090094705
