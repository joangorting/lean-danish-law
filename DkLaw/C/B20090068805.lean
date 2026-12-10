import DkLaw.Basic
import DkLaw.D.A20260036629
import DkLaw.D.A20260062929

namespace DkLaw.C.B20090068805
open DkLaw

def extRefs_A20260036629_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260036629", "30 a", 1⟩, ⟨"§ 1, stk. 1", "A20260036629", "30 a", 2⟩, ⟨"§ 4, stk. 1", "A20260036629", "30 a", 3⟩, ⟨"Indledning (hjemmel)", "A20260036629", "30 a", 4⟩, ⟨"Indledning (hjemmel)", "A20260036629", "54", 1⟩]
def expectedExtFaults_A20260036629_0 : List ParaFault := []
theorem ext_verified_A20260036629_0 : checkExtParaRefsTo DkLaw.D.A20260036629.law extRefs_A20260036629_0 = expectedExtFaults_A20260036629_0 := by decide +kernel

def extRefs_A20260062929_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260062929", "2", 2⟩, ⟨"§ 6, stk. 1", "A20260062929", "2", 2⟩, ⟨"§ 7, stk. 1", "A20260062929", "2", 2⟩]
def expectedExtFaults_A20260062929_0 : List ParaFault := []
theorem ext_verified_A20260062929_0 : checkExtParaRefsTo DkLaw.D.A20260062929.law extRefs_A20260062929_0 = expectedExtFaults_A20260062929_0 := by decide +kernel

end DkLaw.C.B20090068805
